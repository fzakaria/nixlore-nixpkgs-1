From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 16:51:11 +0000
Message-ID: <406825.rc2091609771@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090371630@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090371630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091609771
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -58,11 +58,13 @@ jobs:
>              --arg chunkSize 10000
>            # If it uses too much memory, slightly decrease chunkSize
>  
> +          nix-store --export "$(readlink result)" | gzip -n -9 > eval.nar.gz
> +

So I was able to repro on aarch64-darwin now, which makes things much easier for me. (I have no idea why I wasn't able to before, maybe I was getting some wires crossed.)

The eval drv is defined like this:
```nix
    runCommand "nixpkgs-eval-${evalSystem}"
      {
        nativeBuildInputs = [
          nix
          time
          procps
          jq
        ];
        env = {
          inherit evalSystem chunkSize;
        };
      }
```

Keeping in mind that `nix`, `time`, `procps`, and `jq` all come from *the pinned CI Nixpkgs*, let's look at the result of evaluating Nixpkgs at the current HEAD of this PR's branch:
```
nixVersions.nix_2_24.aarch64-darwin                                         dev=/nix/store/r3b21gjfmcgn46lzng8fk39vwv9brm3m-nix-2.24.14-dev;doc=/nix/store/gp9llp23xil6dx1913178inaghgzyfh9-nix-2.24.14-doc;man=/nix/store/ndgyf3m0pwfad0mzq2h73i4v1fwilqk3-nix-2.24.14-man;/nix/store/88phshibil7l301sjrv84pxgm8cjwzl0-nix-2.24.14
```

And what's the Nix we used in the eval drv?
```
$ nix-store --query --outputs /nix/store/7r8x4r9laj8hm7ymj1pbls73dy9yhk75-nix-2.24.14.drv
/nix/store/88phshibil7l301sjrv84pxgm8cjwzl0-nix-2.24.14
```

So depending on how close the pinned CI Nixpkgs is to the Nixpkgs checkout being eval'd, there's a good chance the eval drvs dependencies will be pulled in as *requisites of the eval output itself*, by virtue of the paths being mentioned, which is why we need to obfuscate them.
