From: "rgoldberg" <rgoldberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor mas package + update from 1.9.0 release -> 2.1.0 release
Date: Wed, 23 Apr 2025 04:23:02 +0000
Message-ID: <400745.rc2055222469@nixpkgs.nixlore.dev>
In-Reply-To: <400745.rc2054691275@nixpkgs.nixlore.dev>
References: <400745@nixpkgs.nixlore.dev> <400745.rc2054691275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400745#discussion_r2055222469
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

@emilazy @reckenrode I am the current developer of mas.

@ed9w2in6 has been in touch with me about getting mas working on macOS 10.15 & 11.

Is there any simple way for users to install `libswift_Concurrency.dylib` into `/usr/lib/swift`, assuming mas will be able to use it from there?

Is there any other way of ensuring that all users can run mas on macOS 10.15 & 11, without the mas .pkg installer needing to contain the dylib?

I think that macOS 11 can run an Xcode version that would provide Swift Concurrency to other programs, but macOS 10.15 cannot run that Xcode. Even if they both could run a new enough Xcode, it would be a bad idea to require a gigabyte plus sized app jut to run mas.

I don't really know much about setting up .pkg installers. If I had to distribute the dylib with mas, what version of the dylib should I use for macOS 10.15 & what for 11? Where can I obtain it/them?

I'd prefer to not unnecessarily install the dylib on macOS 12+. Can mas have one installer that only installs the appropriate dylib on macOS 10.15, the appropriate dylib on macOS 11, and nothing on macOS 12+?

How many mas users run macOS 10.15 or 11? I'd imagine that they'd have upgraded to 12+ if possible for their Mac, because mas is all about keeping software up to date. If this is just for 10 people around the world, it might be simpler to just have provide instructions about installing/copying `libswift_Concurrency.dylib` into `/usr/lib/swift`.

Thanks for any potential help.
