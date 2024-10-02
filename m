From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alexandria: init at 0.12
Date: Wed, 02 Oct 2024 17:17:30 +0000
Message-ID: <345926.rc1784929589@nixpkgs.nixlore.dev>
In-Reply-To: <345926.patch.975bf7a1f504@nixpkgs.nixlore.dev>
References: <345926@nixpkgs.nixlore.dev> <345926.patch.975bf7a1f504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345926#discussion_r1784929589
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alexandria/package.nix b/pkgs/by-name/al/alexandria/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  webui = callPackage ./webui.nix {
> +    inherit
> +      meta
> +      pname
> +      version
> +      src
> +      ;
> +  };

To make overriding easier, please also `inherit` it into `passthru` (which is the usual pattern for webuis).
