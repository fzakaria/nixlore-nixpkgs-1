From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Sun, 23 Mar 2025 20:51:33 +0000
Message-ID: <355716.rc2009247569@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.662685a42111@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.662685a42111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2009247569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,302 @@
> [...]
> +
> +    # Alist may store files in local paths, so make the alist user permanent.
> +    users.users.alist = lib.mkIf (cfg.user == null) {
> +      description = "Alist user";
> +      isSystemUser = true;
> +      group = if (cfg.group == null) then "alist" else cfg.group;
> +    };
> +    users.groups.alist = lib.mkIf (cfg.group == null) { };

```suggestion
    users.users.alist = lib.mkIf (cfg.user == "alist") {
      description = "Alist user";
      isSystemUser = true;
      inherit (cfg) group;
    };
    users.groups.alist = lib.mkIf (cfg.group == "alist") { };
```
