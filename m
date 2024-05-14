From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.openai-whisper: fix Darwin build
Date: Tue, 14 May 2024 17:01:34 +0000
Message-ID: <311503.rc1600376430@nixpkgs.nixlore.dev>
In-Reply-To: <311503.rc1599554363@nixpkgs.nixlore.dev>
References: <311503@nixpkgs.nixlore.dev> <311503.rc1599554363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311503#discussion_r1600376430
X-GitHub-Login: malob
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

Made this change.
