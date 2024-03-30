From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add parseLinuxConfig, linuxManualConfig: refactor readConfig
Date: Sat, 30 Mar 2024 05:04:57 +0000
Message-ID: <299926.c2027918507@nixpkgs.nixlore.dev>
In-Reply-To: <299926@nixpkgs.nixlore.dev>
References: <299926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299926#issuecomment-2027918507
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is the benchmark script:
https://gist.github.com/linyinfeng/099b6061a08fc381e28c7a3eaa612f01.

I found that I made some mistakes in `packages.<system>.config-diff` part of the script. But the conclusion does not change, the parse results of two `readConfig`s are exactly the same on the config of my laptop. I have updated the code in gist.
```nix
      packages.${testSystem} = let
        formattedJSON = name:
          pkgs.runCommand name { } ''
            ${pkgs.jq}/bin/jq <"${
              toFile "original" (toJSON self.lib.${name})
            }" > $out
          '';
      in {
        config-diff = runCommand "config-diff" { } ''
          diff "${formattedJSON "configOriginal"}" "${formattedJSON "configNew"}"
          touch $out
        '';
```
