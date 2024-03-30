From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor tailscale nginx-auth module
Date: Sat, 30 Mar 2024 13:14:56 +0000
Message-ID: <293954.rc1545355454@nixpkgs.nixlore.dev>
In-Reply-To: <293954.patch.3cf6c4ddb3e9@nixpkgs.nixlore.dev>
References: <293954@nixpkgs.nixlore.dev> <293954.patch.3cf6c4ddb3e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293954#discussion_r1545355454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-auth.nix b/nixos/modules/services/networking/tailscale-auth.nix
> @@ -0,0 +1,105 @@
> [...]
> +    };
> +
> +    systemd.services.tailscale-nginx-auth = {
> +      description = "Tailscale NGINX Authentication service";
> +      requires = [ "tailscale-nginx-auth.socket" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${getExe cfg.package}";

```suggestion
        ExecStart = getExe cfg.package;
```
