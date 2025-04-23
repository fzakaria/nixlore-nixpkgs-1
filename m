From: "rgoldberg" <rgoldberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor mas package + update from 1.9.0 release -> 2.1.0 release
Date: Wed, 23 Apr 2025 22:10:01 +0000
Message-ID: <400745.rc2056932924@nixpkgs.nixlore.dev>
In-Reply-To: <400745.rc2054691275@nixpkgs.nixlore.dev>
References: <400745@nixpkgs.nixlore.dev> <400745.rc2054691275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400745#discussion_r2056932924
X-GitHub-Login: rgoldberg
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

@emilazy Thank you very much for the detailed responses.

Do you know of any simpler way to include the dylib in the output than following the instructions in the [post](https://blog.eidinger.info/develop-a-command-line-tool-using-swift-concurrency#heading-bonus-tip) linked to by the [post](https://nonstrict.eu/blog/2023/using-async-await-in-a-commandline-tool-on-older-macos-versions/) that you shared?

I imagine that, for macOS 12+, I should not include the dylib or `libswiftCompatibilityConcurrency.a`, because I want to use the default dylib from macOS itself. Do you know how to statically link to `libswiftCompatibilityConcurrency.a`, especially only for macOS 10.15 & 11 output? Sorry if I'm asking neophyte questions, but I haven't had to statically link or dynamically link dylibs before (I come from JVM/some web/other non-manual-linking worlds, while the one Swift project on which I'm working hasn't needed to link before…)

I still might just leave everything as is unless I receive more issues about newer mas versions not working in macOS 10.15 or 11, mainly because my time might be better allocated to more pressing concerns for 99%+ of users.

Thanks for any additional insight.
