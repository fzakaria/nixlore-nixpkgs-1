From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.openai-whisper: fix Darwin build
Date: Tue, 14 May 2024 07:57:11 +0000
Message-ID: <311503.rc1599554363@nixpkgs.nixlore.dev>
In-Reply-To: <311503.patch.b39a6cb3dede@nixpkgs.nixlore.dev>
References: <311503@nixpkgs.nixlore.dev> <311503.patch.b39a6cb3dede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311503#discussion_r1599554363
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
> @@ -44,17 +44,17 @@ buildPythonPackage rec {
> [...]
>      more-itertools
>      numba
>      numpy
> -    openai-triton
>      tiktoken
>      torch
>      tqdm
> +  ] ++ lib.optionals (stdenv.isLinux && stdenv.isx86_64) [

```suggestion
  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform openai-triton) [
```

This should the better way to do this. Not sure why upstream restricts it the way it does.
