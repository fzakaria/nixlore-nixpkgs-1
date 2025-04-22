From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor mas package + update from 1.9.0 release -> 2.1.0 release
Date: Tue, 22 Apr 2025 20:03:53 +0000
Message-ID: <400745.rc2054774894@nixpkgs.nixlore.dev>
In-Reply-To: <400745.rc2054691275@nixpkgs.nixlore.dev>
References: <400745@nixpkgs.nixlore.dev> <400745.rc2054691275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400745#discussion_r2054774894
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

I checked the linked issue. If you set an older deployment target and use Swift Concurrency, Xcode will put the back-deploy dylib in the bundle at `Contents/Frameworks`. `mas` is a command-line application, which doesn’t do that automatically. You have to do it yourself. I found [this article][article] linked in [another issue][issue]. Symlinking the Swift Concurrency back-deploy next to the `mas` binary should work here.

The reason it works is the `mas` binary is built with three rpaths: `/usr/lib/swift`,`@loader_path` (which resolves to the folder where the `mas` binary is located), and a path to Swift 5.5 in Xcode. On systems that support Swift Concurrency, they will use the system dylib. On ones that do not, they will use the backdeploy dylib next to the binary. If you happen to have that old Xcode installed, it will also work. 

[article]: https://nonstrict.eu/blog/2023/using-async-await-in-a-commandline-tool-on-older-macos-versions/
[issue]: https://github.com/ActivityWatch/activitywatch/issues/801
