From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bcachefs: update comments, release-notes, only use IFS for bcachefs, update bcachefs-tools and module
Date: Tue, 09 Jan 2024 15:25:37 +0000
Message-ID: <279852.rc1446236664@nixpkgs.nixlore.dev>
In-Reply-To: <279852.patch.5a06c7fc22d6@nixpkgs.nixlore.dev>
References: <279852@nixpkgs.nixlore.dev> <279852.patch.5a06c7fc22d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279852#discussion_r1446236664
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -19,21 +20,38 @@
> [...]
> -    hash = "sha256-Yq631LPpWal0hsEJS0dOtiox1295tYgUWJVIw+bsbnw=";
> +    hash = "sha256-zb2ROcOZ9e4/h9OM/iSEO9VfgIYzLnZSBHVVi/ipLNM=";
>    };
>  
> +  # FIXME: Remove next versioned tag
> +  patches = [
> +    (fetchpatch {
> +      name = "use-libexec-instead-of-lib.patch";

Not strictly necessary, but it seems saner to include it than not.
