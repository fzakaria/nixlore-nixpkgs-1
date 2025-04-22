From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor mas package + update from 1.9.0 release -> 2.1.0 release
Date: Tue, 22 Apr 2025 19:58:21 +0000
Message-ID: <400745.rc2054767976@nixpkgs.nixlore.dev>
In-Reply-To: <400745.rc2054691275@nixpkgs.nixlore.dev>
References: <400745@nixpkgs.nixlore.dev> <400745.rc2054691275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400745#discussion_r2054767976
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
> @@ -1,65 +1,84 @@
> [...]
>  
> -    runHook postInstall
> -  '';
> +      for systemLib in "''${!systemLibs[@]}"; do
> +      install_name_tool -change "/usr/lib/swift/$systemLib" "${swift.swift.lib}/${swift.swiftLibSubdir}/$systemLib" "$out/bin/mas"
> +      done
> +      install_name_tool -rpath "${masRpathOrigin}" "${swift.swift.lib}/${swift.swiftLibSubdir}" "$out/bin/mas"
> +    '';

Yeah I agree that our Swift probably shouldn’t be providing runtime libraries on macOS at all.
