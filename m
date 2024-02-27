From: "coryan" <coryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-cloud-cpp: simplify excluded test list
Date: Tue, 27 Feb 2024 21:31:05 +0000
Message-ID: <291716.rc1505025209@nixpkgs.nixlore.dev>
In-Reply-To: <291716.rc1504120769@nixpkgs.nixlore.dev>
References: <291716@nixpkgs.nixlore.dev> <291716.rc1504120769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291716#discussion_r1505025209
X-GitHub-Login: coryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
> @@ -106,16 +105,18 @@ stdenv.mkDerivation rec {
> [...]
> 
> -    # disable tests that contact the internet
> -    ctest --exclude-regex '^(${lib.concatStringsSep "|" excludedTests.whole})'
> +    # Disable any integration tests, which need to contact the internet.
> +    # Also disable the `storage_benchmark_*` tests. With Protobuf < v23.x they
> +    # require -DGOOGLE_CLOUD_CPP_ENABLE_CTYPE_WORKAROUND=ON. With
> +    # Protobuf  >= v23.x they require They require setting
> +    # -DGOOGLE_CLOUD_CPP_ENABLE_CTYPE_WORKAROUND=OFF

Done. Please take another look.
