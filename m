From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] xen: code quality updates and generic patch deduplication
Date: Wed, 21 Aug 2024 09:50:23 +0000
Message-ID: <333948.rc1724771910@nixpkgs.nixlore.dev>
In-Reply-To: <333948.rc1724143683@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev> <333948.rc1724143683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948#discussion_r1724771910
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -701,11 +705,14 @@ stdenv.mkDerivation (finalAttrs: {
>        # Development headers in $dev/include.
>        mit
>      ];
> -    maintainers = with lib.maintainers; [ sigmasquadron ];
> +    # This automatically removes maintainers from EOL versions of Xen, so we aren't bothered about versions we don't explictly support.

4.16 will be EOL in December. Once that happens, the number will be updated to only support 4.17 and above, but the sources for 4.16 will be kept. Once 4.17 becomes EOL, the files relating to 4.16 will be removed, and so on.

One thing I haven't figured out yet is how to let people know the files were removed from Nixpkgs if they try to install a very EOL version. Should I add an entry to every removed Xen version to top-level/aliases.nix, or would entries in packages.nix in the Xen tree be more appropriate?
