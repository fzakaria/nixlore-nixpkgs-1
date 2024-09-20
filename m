From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-gcc-version: Remove conditional for vc4 and relibc
Date: Fri, 20 Sep 2024 00:08:48 +0000
Message-ID: <343146.r2316944705@nixpkgs.nixlore.dev>
In-Reply-To: <343146@nixpkgs.nixlore.dev>
References: <343146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343146#pullrequestreview-2316944705
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM; thanks! But this is being bumped to 14 in https://github.com/NixOS/nixpkgs/pull/340612, so maybe this should go to `staging` instead to avoid a merge conflict?

I wonder if this conditional in `pkgs/development/compilers/gcc/common/dependencies.nix` might be dubious for the same reason:

```nix
  ++ optionals (with stdenv.targetPlatform; isVc4 || isRedox && flex != null) [ flex ]
```

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
