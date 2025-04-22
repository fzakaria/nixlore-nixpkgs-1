From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] starsector: refactor, initial modding infrastructure
Date: Tue, 22 Apr 2025 23:29:55 +0000
Message-ID: <352214.rc2055019213@nixpkgs.nixlore.dev>
In-Reply-To: <352214.patch.4402c5812b00@nixpkgs.nixlore.dev>
References: <352214@nixpkgs.nixlore.dev> <352214.patch.4402c5812b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352214#discussion_r2055019213
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starsector/package.nix b/pkgs/by-name/st/starsector/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +      **Note:** as the mods will be stored inside the read-only /nix/store, they will not be able to write files during runtime, which may cause game crashes if they attempt to do anyway.
> +    '';
> +    homepage = "https://fractalsoftworks.com";
> +    downloadPage = finalAttrs.meta.homepage + "/preorder";
> +    changelog = finalAttrs.meta.homepage + "/blog";
> +    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
> +    license = lib.licenses.unfree;
> +    platforms = lib.systems.inspect.patternLogicalAnd lib.systems.inspect.patterns.isUnix lib.systems.inspect.patterns.isx86_64;

This includes many platforms, such as Windows Cygwin, would starsector linux version work on those?
