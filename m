From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Mon, 23 Oct 2023 10:10:44 +0000
Message-ID: <262789.r1691489688@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#pullrequestreview-1691489688
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! That's a way cleaner way of fetching the artifacts. didn't know flutter had that command.
I left a few comments, but I might add more later since this pr is quite big and I still haven't had the time to see all of it

Also, thanks to this PR, we can remove the FLUTTER_CACHE_DIR variable.

1. remove its section from move-cache.patch
2. remove the line to set it in the immutableFlutter wrapper
3. in `fetch-artifacts.nix`, do this instead:
```
  lndir -silent ${flutter} .
  HOME="$NIX_BUILD_TOP" FLUTTER_ROOT="." flutter precache -v '--${platform}' ${builtins.concatStringsSep " " (map (p: "'--no-${p}'") (lib.remove platform platforms))}
  find ./bin/cache -type l -exec rm {} \;
  cp -r ./bin/cache $out
```
