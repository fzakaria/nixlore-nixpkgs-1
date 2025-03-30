From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soarca: init at 1.1.0-beta-1-unstable-2024-12-19
Date: Sun, 30 Mar 2025 20:16:17 +0000
Message-ID: <367485.rc2020243342@nixpkgs.nixlore.dev>
In-Reply-To: <367485.patch.05ec7abf6fc9@nixpkgs.nixlore.dev>
References: <367485@nixpkgs.nixlore.dev> <367485.patch.05ec7abf6fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367485#discussion_r2020243342
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/soarca.nix b/nixos/modules/services/security/soarca.nix
> @@ -0,0 +1,117 @@
> [...]
> +    users.users = lib.optionalAttrs (cfg.user == "soarca") {
> +      soarca = {
> +        group = cfg.group;
> +        isNormalUser = true;
> +      };
> +    };
> +
> +    users.groups = lib.optionalAttrs (cfg.group == "soarca") {

```suggestion
    users.groups = lib.mkIf (cfg.group == "soarca") {
```
