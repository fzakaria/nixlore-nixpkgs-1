From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python312Packages.triton` build failure on x86_64-linux as of `13bb3040`
Date: Sun, 27 Oct 2024 11:37:04 +0000
Message-ID: <350117.c2439978216@nixpkgs.nixlore.dev>
In-Reply-To: <350117@nixpkgs.nixlore.dev>
References: <350117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350117#issuecomment-2439978216
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for picking up the triton-bin issue.
The original issue (about the source build of triton) doesn't seem to be reproducible or maybe was specific to that concrete revision, I don't think it's worth the time to find out which
```
❯ git pull 
...
Updating 6422c786dd51..23664a7358c5                                                                                                                            
Fast-forward 
...
❯ nom build .#python3Packages.triton --print-out-paths 
Finished at 11:30:20 after 0s
/nix/store/m68xm8gyf282m79hf1phl6z4n6bz4xgd-python3.12-triton-3.1.0
❯ nom build -f "<nixpkgs>" --arg config "{ cudaSupport = true; allowUnfree = true; }" python3Packages.triton --print-out-paths 
Finished at 11:31:22 after 0s
/nix/store/0acx76pmmk9zlrp9dfcsrir7q0gv6i6b-python3.12-triton-2.1.0
❯ git show HEAD
commit 23664a7358c599dd4f975f16cea0865bf423e83d (HEAD -> master, nixos/master, nixos/HEAD)
Merge: 3de6ab6d99de 2f5d739cfeb6
Author: Stig <stig@stig.io>
Date:   Sun Oct 27 10:41:34 2024 +0000

    perlPackages.AppSqitch: 1.4.0 -> 1.4.1 (#351171)
```
