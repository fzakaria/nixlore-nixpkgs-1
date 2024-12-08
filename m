From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sun, 08 Dec 2024 01:17:37 +0000
Message-ID: <362844.c2525368706@nixpkgs.nixlore.dev>
In-Reply-To: <362844@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#issuecomment-2525368706
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this double counts as there are some attributes which map to the same path. eg: `llvm_19` `llvmPackages_19.llvm` and `llvmPackages_19.libllvm` are all the same package and should only be counted as 1 rebuild but I believe that this PR will count it as 3.
> 
> Very true. Now I understand your many-to-one point. I think that the current implem also suffers from this issue. I don't know how crucial it is though. Of course, having an accurate solution would be better though.

yes the current implementation also has this problem. also seemed like it missed a rebuild when  the `meta.platforms` changed from `linux` -> `unix`. eg: https://github.com/NixOS/nixpkgs/actions/runs/12178480057 the labels are now correct only due to ofborg but if looking at the `changed.json` it lists:
```
  "labels": [
    "10.rebuild-linux: 1-10",
    "10.rebuild-darwin: 0"
  ]
```
but darwin should also get a rebuild -- not sure if this PR has the same issue. the sql does the right thing given the same inputs.
