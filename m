From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 19 Oct 2025 18:37:03 +0000
Message-ID: <424188.rc2443435505@nixpkgs.nixlore.dev>
In-Reply-To: <424188.patch.4dfe211a7de9@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.patch.4dfe211a7de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2443435505
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rustical.nix b/nixos/tests/rustical.nix
> @@ -0,0 +1,20 @@
> [...]
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("rustical.service")
> +    machine.wait_for_open_port(4000)
> +    machine.succeed("curl --fail http://localhost:4000")
> +  '';
> +}

It would be really nice if this test could be expanded a bit to ensure that principals can be set up correctly, the database is working correctly, etc.

This test assumes you've applied the "put config in etc" and "add package to systemPackages" suggestions

```suggestion
{ pkgs, lib, ... }:
{
  name = "rustical";
  meta.maintainers = pkgs.rustical.meta.maintainers;

  nodes.machine =
    { pkgs, ... }:
    {
      services.rustical.enable = true;
      environment.systemPackages = with pkgs; [ calendar-cli ];
    };

  testScript = let
    createPrincipalScript = pkgs.writeScript "rustical-create-principal" ''
      #!${lib.getExe pkgs.expect}
      spawn rustical principals create alice --password
      expect "Enter your password:\r"
      send "foobar\r"
      expect eof
    '';

    calendarCliConfig = (pkgs.formats.json { }).generate "rustical-test-calendar-cli.json" {
      default = {
        caldav_user = "alice";
        caldav_url = "http://localhost:4000/caldav/";
        calendar_url = "http://localhost:4000/caldav/principal/alice";
      };
      testcal = {
        inherits = "default";
        calendar_url = "http://localhost:4000/caldav/principal/alice/testcal";
      };
    };
  in ''
    machine.wait_for_unit("rustical.service")
    machine.wait_for_open_port(4000)

    with subtest("Smoketest"):
      machine.succeed("curl --fail http://localhost:4000")

    with subtest("Create principal"):
      machine.succeed("sudo -- ${createPrincipalScript}")
      machine.succeed("sudo -- rustical principals list | grep alice")

    with subtest("Generate token for principal"):
      machine.succeed("curl -f -c cookies.txt -d 'username=alice&password=foobar' http://localhost:4000/frontend/login")
      machine.succeed("curl -f -b cookies.txt -d 'name=mytoken' http://localhost:4000/frontend/user/alice/app_token > token.txt")

    with subtest("Interact with caldav"):
      machine.succeed('calendar-cli --config-file ${calendarCliConfig} --caldav-pass "$(cat token.txt)" calendar create testcal')
      machine.succeed('calendar-cli --config-file ${calendarCliConfig} --config-section testcal --caldav-pass "$(cat token.txt)" calendar add 2013-10-01 testevent')
  '';
}
```
