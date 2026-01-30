From: "Nexucis" <Nexucis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Fri, 30 Jan 2026 10:05:13 +0000
Message-ID: <411771.rc2745524573@nixpkgs.nixlore.dev>
In-Reply-To: <411771.rc2533008705@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.rc2533008705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2745524573
X-GitHub-Login: Nexucis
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

actually you could try the connection between Perses and Prometheus using only cURL. You need to use the internal proxy in Perses to do so.

This is something you can do by changing the config in the datasource. That would give something like that:

```yaml
kind: "Datasource"
metadata:
  name: "my-prometheus"
  project: "my-project"
spec:
  default: true
  plugin:
    kind: "PrometheusDatasource"
    spec:
      proxy:
        kind: "HTTPProxy"
        spec:
          url: "http://example.com/"
```

then you can try the connection using the URL http://127.0.0.1:8080/proxy/projects/my-project/datasources/my-prometheus/api/v1/status/config

if it works it will return the config of Prometheus.
