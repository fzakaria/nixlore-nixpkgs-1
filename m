From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sun, 22 Dec 2024 16:36:14 +0000
Message-ID: <330567.rc1894989036@nixpkgs.nixlore.dev>
In-Reply-To: <330567.rc1894981314@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.rc1894981314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1894989036
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -72,6 +72,7 @@ let
>        chunkSize,
>        checkMeta ? true,
>        includeBroken ? true,
> +      includeSubpackages ? evalSystem != "aarch64-darwin" && evalSystem != "x86_64-darwin",

> The problem is I need to disable eval for Darwin

That's what I was questioning. With this line:

```
pkgsLLVM = if stdenv.hostPlatform.isDarwin then self else
```

eval should succeed on darwin, right?

In fact, it should just refer to the same attributes as on the top-level, so eval on darwin should be a no-op? What am I missing?
