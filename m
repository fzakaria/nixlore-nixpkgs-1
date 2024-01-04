From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colstr: init at 1.0.0
Date: Thu, 04 Jan 2024 20:14:37 +0000
Message-ID: <276491.rc1442209804@nixpkgs.nixlore.dev>
In-Reply-To: <276491.patch.3522351939a8@nixpkgs.nixlore.dev>
References: <276491@nixpkgs.nixlore.dev> <276491.patch.3522351939a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276491#discussion_r1442209804
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colstr/package.nix b/pkgs/by-name/co/colstr/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = version;
> +    hash = "sha256-0V2S/yYu5L7qxkT4Zf18x9+cHoPMztFmgSywpxF8QqA=";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    $CXX main.cpp

From my experience on Bash oddities, I would prefix this with eval:

```suggestion
    eval $CXX main.cpp
```

Or better - since `c++`  is the standardized name of this compiler,

```suggestion
    eval ${stdenv.cc.targetPrefix}c++ main.cpp
```
