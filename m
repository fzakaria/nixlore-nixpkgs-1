From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs/kde-pim: init
Date: Wed, 03 Jul 2024 07:50:38 +0000
Message-ID: <299599.rc1663704517@nixpkgs.nixlore.dev>
In-Reply-To: <299599.patch.aa5ebae159f7@nixpkgs.nixlore.dev>
References: <299599@nixpkgs.nixlore.dev> <299599.patch.aa5ebae159f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299599#discussion_r1663704517
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kde-pim.nix b/nixos/modules/programs/kde-pim.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = with pkgs.kdePackages; [
> +      # core packages
> +      akonadi
> +      kdepim-runtime
> +    ] ++ lib.optionals cfg.kmail [
> +      akonadiconsole

```suggestion
      akonadiconsole
      akonadi-search
```

The search is required for indexing the mails.
