From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Mon, 17 Nov 2025 07:37:25 +0000
Message-ID: <411771.rc2533008705@nixpkgs.nixlore.dev>
In-Reply-To: <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2533008705
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/perses.nix b/nixos/tests/perses.nix
> @@ -0,0 +1,25 @@
> [...]
> +    with subtest("Perses starts"):
> +        machine.wait_for_unit("perses.service")
> +        machine.wait_for_open_port(8080)
> +        machine.succeed("percli login http://127.0.0.1:8080")
> +        machine.succeed("percli version")
> +        machine.succeed("percli config")
> +        machine.succeed("percli plugin list | grep 'Prometheus'")
> +  '';

Unfortunately, it seems we can't test the connection from perses to prometheus without using a javascript engine like selenium or similar, but I think the test can be expanded to test that both the database and the settings work correctly.

```suggestion
  nodes.machine = { pkgs, ... }: {
    services.perses = {
      enable = true;

      settings.provisioning.folders = [
        (pkgs.writeTextDir "perses-test-provision-project.yaml" ''
          kind: "Project"
          metadata:
            name: "my-project"
        '')
        (pkgs.writeTextDir "perses-test-provision-datasource.yaml" ''
          kind: "Datasource"
          metadata:
            name: "my-prometheus"
            project: "my-project"
          spec:
            default: true
            plugin:
              kind: "PrometheusDatasource"
              spec:
                directUrl: "http://example.com/"
        '')
      ];
    };
  };

  testScript = ''
    with subtest("Perses starts"):
        machine.wait_for_unit("perses.service")
        machine.wait_for_open_port(8080)
        machine.succeed("percli login http://127.0.0.1:8080")
        machine.succeed("percli version")
        machine.succeed("percli config")
        machine.succeed("percli plugin list | grep 'Prometheus'")

    with subtest("Query resources"):
        machine.succeed("percli get projects | grep my-project")
        machine.succeed("percli project my-project")
        machine.succeed("percli get datasources | grep my-prometheus")
        machine.succeed("curl --fail -s 127.0.0.1:8080/api/v1/projects/my-project/datasources/my-prometheus")
  '';
```
