From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/komga: add service hardening and misc format changes.
Date: Fri, 01 Mar 2024 10:54:59 +0000
Message-ID: <292477.rc1508826758@nixpkgs.nixlore.dev>
In-Reply-To: <292477.patch.636584b3ff55@nixpkgs.nixlore.dev>
References: <292477@nixpkgs.nixlore.dev> <292477.patch.636584b3ff55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292477#discussion_r1508826758
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/komga.nix b/nixos/modules/services/web-apps/komga.nix
> @@ -1,99 +1,123 @@
> [...]
> +
> +        serviceConfig = {
> +          User = cfg.user;
> +          Group = cfg.group;
> +
> +          Type = "simple";
> +          Restart = "on-failure";
> +          ExecStart = "${getExe pkgs.komga}";

```suggestion
          ExecStart = getExe pkgs.komga;
```
