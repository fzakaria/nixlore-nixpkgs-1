From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Sun, 29 Sep 2024 22:56:35 +0000
Message-ID: <345192.rc1780197324@nixpkgs.nixlore.dev>
In-Reply-To: <345192.rc1780195386@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev> <345192.rc1780195386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#discussion_r1780197324
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/xen/default.nix b/pkgs/build-support/xen/default.nix
> @@ -103,11 +107,22 @@ let
> [...]
>      latest
> +    genericPatchList
>      pkg
>      ;
>  
>    # Mark versions older than minSupportedVersion as EOL.
> -  minSupportedVersion = "4.17";
> +  minSupportedVersion = "4.16";

I'd rather keep it at the upstream value. My reasoning is that people maintaining their own downstream Xen derivations might want to use the generic builder to build a 4.16 or 4.17 Xen, and since the updateScript that depended on grepping the value no longer exists, we have no reason to restrict the builder arbitrarily.
