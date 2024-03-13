From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idb-companion: init at 1.1.8
Date: Wed, 13 Mar 2024 07:58:44 +0000
Message-ID: <290932.rc1522701304@nixpkgs.nixlore.dev>
In-Reply-To: <290932.rc1522691327@nixpkgs.nixlore.dev>
References: <290932@nixpkgs.nixlore.dev> <290932.rc1522691327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290932#discussion_r1522701304
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idb-companion/package.nix b/pkgs/by-name/id/idb-companion/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp -r ./* $out/bin/
> +    ln -s $out/bin/bin/idb_companion $out/bin/idb_companion
> +
> +    runHook postInstall
> +  '';

@drupol : The problem with this approach is that the Framework folder which is necessary gets left out:
```
[nix-shell:~/code/experiments/status-mobile]$ idb_companion
dyld[51661]: Library not loaded: @rpath/FBControlCore.framework/Versions/A/FBControlCore
  Referenced from: <86D0A585-D0B1-30C8-BA25-9F3E3AB1E2DB> /nix/store/l7p3bs1fgr36597jj65qg3n8py3mzbdv-idb-companion-1.1.8/bin/idb_companion
  Reason: tried: '/usr/lib/swift/FBControlCore.framework/Versions/A/FBControlCore' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/FBControlCore.framework/Versions/A/FBControlCore' (no such file), '/nix/store/l7p3bs1fgr36597jj65qg3n8py3mzbdv-idb-companion-1.1.8/Frameworks/FBControlCore.framework/Versions/A/FBControlCore' (no such file), '/usr/lib/swift/FBControlCore.framework/Versions/A/FBControlCore' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/FBControlCore.framework/Versions/A/FBControlCore' (no such file), '/nix/store/l7p3bs1fgr36597jj65qg3n8py3mzbdv-idb-companion-1.1.8/Frameworks/FBControlCore.framework/Versions/A/FBControlCore' (no such file), '/Library/Frameworks/FBControlCore.framework/Versions/A/FBControlCore' (no such file), '/System/Library/Frameworks/FBControlCore.framework/Versions/A/FBControlCore' (no such file, not in dyld cache)
Abort trap: 6
```
