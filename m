From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: fix darwin compile and link
Date: Fri, 21 Mar 2025 13:35:51 +0000
Message-ID: <390602.rc2007594898@nixpkgs.nixlore.dev>
In-Reply-To: <390602.rc2007583270@nixpkgs.nixlore.dev>
References: <390602@nixpkgs.nixlore.dev> <390602.rc2007583270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390602#discussion_r2007594898
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jb/jbigkit/package.nix b/pkgs/by-name/jb/jbigkit/package.nix
> @@ -14,37 +14,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        hash = "sha256-Yq5qCTF7KZTrm4oeWbpctb+QLt3shJUGEReZvd0ey9k=";
> +      })
> +      # Archlinux patch: fix heap overflow
> +      (fetchpatch {
> +        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/0015-jbg_newlen-check-for-end-of-file-within-MARKER_NEWLE.patch";
> +        hash = "sha256-F3qA/btR9D9NfzrNY76X4Z6vG6NrisI36SjCDjS+F5s=";
> +      })
> +    ];

Apologies for my oversight, I have pushed a new commit.
