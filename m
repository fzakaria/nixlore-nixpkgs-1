From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor mas package + update from 1.9.0 release -> 2.1.0 release
Date: Wed, 23 Apr 2025 01:15:12 +0000
Message-ID: <400745.rc2055104212@nixpkgs.nixlore.dev>
In-Reply-To: <400745.rc2054691275@nixpkgs.nixlore.dev>
References: <400745@nixpkgs.nixlore.dev> <400745.rc2054691275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400745#discussion_r2055104212
X-GitHub-Login: reckenrode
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

> Do you think we should leave this open or just close the pull request?

I think it’s fine to leave open. The current situation with Swift isn’t great, but I’m working on updating it to Swift 6.1, so it should be better for 25.11. I hope to have something that can land shortly after the `master` branch opens up for breaking changes again (since it depends on some of my other recent work for Darwin).
