From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Sat, 19 Apr 2025 00:17:01 +0000
Message-ID: <399610.rc2051271550@nixpkgs.nixlore.dev>
In-Reply-To: <399610.rc2051269100@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev> <399610.rc2051269100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#discussion_r2051271550
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlibrary-desktop/package.nix b/pkgs/by-name/zl/zlibrary-desktop/package.nix
> @@ -0,0 +1,198 @@
> [...]
> +      cp -r * ${phome}
> +      makeWrapper "${phome}/z-library" $out/bin/z-library \
> +        --chdir "${phome}" \
> +        --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath libraries}
> +
> +      runHook postInstall
> +    '';
> +

This package would need a handwritten update script if there is one, and it will involve using API of Wayback Machine to get a snapshot of the src. Because the address of Z-Library's website is always changing (except the onion one), writing an update script would be hard. Therefore, I decide not to include an update script. This package, if merged, will be updated on request or when the package maintainer notice that there is an update.
