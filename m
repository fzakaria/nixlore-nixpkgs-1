From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.0
Date: Tue, 11 Jun 2024 21:15:45 +0000
Message-ID: <319137.rc1635489542@nixpkgs.nixlore.dev>
In-Reply-To: <319137@nixpkgs.nixlore.dev>
References: <319137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319137#discussion_r1635489542
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -6,6 +6,9 @@
>  , abseil-cpp
>  , cmake
>  , eigen
> +, flatbuffers
> +, gbenchmark
> +, glibcLocales

need to support `#include <locale>` in `onnxruntime/core/providers/cpu/text/string_normalizer.cc` (& probably elsewhere).

without this a bunch of `ContribOpTest`s fail (`StringNormalizer*` & `WordConvEmbedding*`)
