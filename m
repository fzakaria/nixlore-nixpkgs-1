From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kotlin-native` fails due to read-only cache in `/nix/store/...`
Date: Wed, 30 Apr 2025 15:25:27 +0000
Message-ID: <326109.c2842370888@nixpkgs.nixlore.dev>
In-Reply-To: <326109@nixpkgs.nixlore.dev>
References: <326109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326109#issuecomment-2842370888
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the `klib/cache` is hardcoded in some way ([GitHub Search: kotlin](https://github.com/search?q=repo%3AJetBrains%2Fkotlin+%22klib%2Fcache%2F%24%22&type=code)). I was able to change this behavior with the `KONAN_HOME` by copying all relevant files into a writable location and symlinking everything else:
```nix
{
  pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  buildInputs = with pkgs; [
    (kotlin-native.overrideAttrs (prev: {
      patchPhase = ''
        substituteInPlace bin/run_konan \
        	--replace-fail 'KONAN_HOME="$(findHome)"' '
        		KONAN_HOME=$(mktemp -d)
        		
        		echo "Current kotlin-native dir:       $(findHome)"
        		echo "New writeable kotlin-native dir: $KONAN_HOME"

        		ln -s "$(findHome)"/* $KONAN_HOME
        		
        		rm $KONAN_HOME/klib
        		mkdir -p $KONAN_HOME/klib

        		ln -s "$(findHome)"/klib/* $KONAN_HOME/klib
        		
        		rm $KONAN_HOME/klib/cache
        		cp -r --no-preserve=mode,ownership "$(findHome)/klib/cache" $KONAN_HOME/klib/cache
        	'
      '';
    }))
  ];
}
```
This seems to resolve the issue with the read-only store, but still throws errors related to:
```bash
...
# Problematic frame:
# V  [libjvm.so+0x5c5cd3]  AccessInternal::PostRuntimeDispatch<G1BarrierSet::AccessBarrier<548964ul, G1BarrierSet>, (AccessInternal::BarrierType)0, 548964ul>::oop_access_barrier(void*, oopDesc*)+0x53
...
```
I am not sure how to proceed from here. (the same applies to the `unstable` channel)
