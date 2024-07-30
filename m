From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libliftoff_0_4: backport gcc-14 build fix
Date: Tue, 30 Jul 2024 06:01:23 +0000
Message-ID: <323407.rc1696355435@nixpkgs.nixlore.dev>
In-Reply-To: <323407.patch.72b09cfd8972@nixpkgs.nixlore.dev>
References: <323407@nixpkgs.nixlore.dev> <323407.patch.72b09cfd8972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323407#discussion_r1696355435
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libliftoff/default.nix b/pkgs/development/libraries/libliftoff/default.nix
> @@ -14,6 +22,21 @@ let
> [...]
> +  libliftoff_0_4 = mkVariant {
> +    version = "0.4.1";
> +    hash = "sha256-NPwhsd6IOQ0XxNQQNdaaM4kmwoLftokV86WYhoa5csY=";
> +    patches = [
> +      # Pull gcc-14 fix:
> +      #   https://gitlab.freedesktop.org/emersion/libliftoff/-/merge_requests/78
> +      (fetchpatch {
> +        name = "gcc-14-calloc.patch";

Nit: It's always nicer to hint which package the patch applies to in the store path.
```suggestion
        name = "libliftoff-gcc-14-calloc.patch";
```
