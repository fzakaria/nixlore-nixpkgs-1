From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctranslate2: enable cuDNN only if it is available
Date: Mon, 04 Dec 2023 19:03:44 +0000
Message-ID: <272084.rc1414356959@nixpkgs.nixlore.dev>
In-Reply-To: <272084.patch.d23df73a07a8@nixpkgs.nixlore.dev>
References: <272084@nixpkgs.nixlore.dev> <272084.patch.d23df73a07a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272084#discussion_r1414356959
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ctranslate2/default.nix b/pkgs/development/libraries/ctranslate2/default.nix
> @@ -87,5 +87,6 @@ stdenv.mkDerivation rec {
>      changelog = "https://github.com/OpenNMT/CTranslate2/blob/${src.rev}/CHANGELOG.md";
>      license = licenses.mit;
>      maintainers = with maintainers; [ hexa misuzu ];
> +    broken = !(withCuDNN -> withCUDA);

`broken = false` when we manually pass `withCUDA = withCuDNN = true` and `cudaPackages_10`?
