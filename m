From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.0
Date: Tue, 11 Jun 2024 21:19:00 +0000
Message-ID: <319137.rc1635492111@nixpkgs.nixlore.dev>
In-Reply-To: <319137@nixpkgs.nixlore.dev>
References: <319137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319137#discussion_r1635492111
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -171,7 +182,8 @@ effectiveStdenv.mkDerivation rec {
>      "-DFETCHCONTENT_QUIET=OFF"
>      "-DFETCHCONTENT_SOURCE_DIR_ABSEIL_CPP=${abseil-cpp.src}"
>      "-DFETCHCONTENT_SOURCE_DIR_DATE=${howard-hinnant-date}"
> -    "-DFETCHCONTENT_SOURCE_DIR_FLATBUFFERS=${flatbuffers}"
> +    "-DFETCHCONTENT_SOURCE_DIR_FLATBUFFERS=${flatbuffers.src}"
> +    "-DFETCHCONTENT_SOURCE_DIR_GOOGLETEST=${gtest.src}"

i feel like `flatbuffers` should fail given issues like https://github.com/microsoft/onnxruntime/issues/14981; maybe the local build i tested out was flawed and it's actually not gonna work in CI
