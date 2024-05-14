From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss-extensions: init
Date: Tue, 14 May 2024 12:46:52 +0000
Message-ID: <307459.rc1599969656@nixpkgs.nixlore.dev>
In-Reply-To: <307459.patch.7c8f7bc948a2@nixpkgs.nixlore.dev>
References: <307459@nixpkgs.nixlore.dev> <307459.patch.7c8f7bc948a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307459#discussion_r1599969656
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/freshrss/default.nix b/pkgs/servers/web-apps/freshrss/default.nix
> @@ -16,26 +17,33 @@ stdenvNoCC.mkDerivation rec {
> [...]
>    '';
> 
> +  postPatch = ''
> +    patchShebangs cli/*.php app/actualize_script.php
> +  '';
> +
> +  passthru.tests = {
> +    inherit (nixosTests) freshrss-sqlite freshrss-pgsql freshrss-http-auth freshrss-none-auth;

I suggest adding a NixOS test for the extensions configuration. This worked for me:
```nix
import ./make-test-python.nix ({ lib, pkgs, ... }: {
  name = "freshrss";

  nodes.machine = { pkgs, ... }: {
    services.freshrss = {
      enable = true;
      baseUrl = "http://localhost";
      authType = "none";
      extensions = [ pkgs.freshrss-extensions.youtube ];
    };
  };

  testScript = ''
    machine.wait_for_unit("multi-user.target")
    machine.wait_for_open_port(80)
    response = machine.succeed("curl -vvv -s http://127.0.0.1:80/i/?c=extension")
    assert '<span class="ext_name disabled">YouTube Video Feed</span>' in response, "Extension not present in extensions page."
  '';
})
```
