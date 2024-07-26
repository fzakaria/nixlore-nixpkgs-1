From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Fri, 26 Jul 2024 08:20:41 +0000
Message-ID: <324127.rc1692690152@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1692690152
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,283 @@
> [...]
> +    group = mkOption {
> +      type = types.str;
> +      default = "immich";
> +      description = "The group immich should run as.";
> +    };
> +
> +    machine-learning = {
> +      enable = mkEnableOption "immich-machine-learning" // {

It's better to write out what exactly the component is rather than assuming the user knows precisely what Immich can do and what they want.

```suggestion
      enable = mkEnableOption "immich's machine-learning functionality to detect faces and search for objects" // {
```
