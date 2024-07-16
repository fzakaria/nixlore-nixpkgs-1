From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic-exporter: init at 0.2.5
Date: Tue, 16 Jul 2024 09:18:29 +0000
Message-ID: <290452.rc1679050267@nixpkgs.nixlore.dev>
In-Reply-To: <290452.patch.0d58b75cba5c@nixpkgs.nixlore.dev>
References: <290452@nixpkgs.nixlore.dev> <290452.patch.0d58b75cba5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290452#discussion_r1679050267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/borgmatic.nix b/nixos/modules/services/monitoring/prometheus/exporters/borgmatic.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  serviceOpts = {
> +    serviceConfig = {
> +      DynamicUser = false;
> +      ProtectSystem = false;
> +      ProtectHome = lib.mkForce false;
> +      ExecStart = ''
> +        ${pkgs.prometheus-borgmatic-exporter}/bin/borgmatic-exporter run \

```suggestion
        ${lib.getExe pkgs.prometheus-borgmatic-exporter} run \
```
and please add meta.mainProgram to the package.
