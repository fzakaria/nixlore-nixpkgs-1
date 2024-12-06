From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: fix build with GCC 14
Date: Fri, 06 Dec 2024 05:17:59 +0000
Message-ID: <362194.rc1872621610@nixpkgs.nixlore.dev>
In-Reply-To: <362194.patch.4ad5c04d32ae@nixpkgs.nixlore.dev>
References: <362194@nixpkgs.nixlore.dev> <362194.patch.4ad5c04d32ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362194#discussion_r1872621610
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -55,13 +54,18 @@ let
>  
>      # - wxScintilla is not used on macOS
>      # - Partially applied upstream changes cause a bug when trying to link against a nonexistent libexpat
> -    prePatch = super.prePatch + ''
> +    postPatch = super.prePatch + ''

This is probably wrong?
