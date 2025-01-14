From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace substituteAll with replaceVars (part 2)
Date: Tue, 14 Jan 2025 07:54:27 +0000
Message-ID: <373658.rc1914386731@nixpkgs.nixlore.dev>
In-Reply-To: <373658.patch.90ef4b5740f2@nixpkgs.nixlore.dev>
References: <373658@nixpkgs.nixlore.dev> <373658.patch.90ef4b5740f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373658#discussion_r1914386731
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1523,10 +1519,7 @@ in
> [...]
>      # https://github.com/camspiers/lens.vim/pull/40/files
>      patches = [
> -      (substituteAll {
> -        src = ./patches/lens-vim/remove_duplicate_g_lens_animate.patch;
> -        inherit languagetool;
> -      })
> +      ./patches/lens-vim/remove_duplicate_g_lens_animate.patch
>      ];

This one is an exception. Not automatically fixed like that, but fixed easily: There is nothing to replace in that patch file, so removed the replaceVars.
