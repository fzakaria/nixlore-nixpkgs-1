From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Sat, 19 Apr 2025 00:20:02 +0000
Message-ID: <399610.rc2051272448@nixpkgs.nixlore.dev>
In-Reply-To: <399610.rc2051269100@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev> <399610.rc2051269100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#discussion_r2051272448
X-GitHub-Login: 0xda157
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

Sorry, I forgot about the fact this isn't from a git repo :facepalm:. Totally reasonable not to include an update script in this case.
