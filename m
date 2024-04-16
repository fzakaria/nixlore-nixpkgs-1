From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python-qt: 3.4.2 -> 3.5.1
Date: Tue, 16 Apr 2024 12:04:02 +0000
Message-ID: <302361.rc1567240069@nixpkgs.nixlore.dev>
In-Reply-To: <302361.rc1567163042@nixpkgs.nixlore.dev>
References: <302361@nixpkgs.nixlore.dev> <302361.rc1567163042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302361#discussion_r1567240069
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/python-qt/default.nix b/pkgs/development/libraries/python-qt/default.nix
> @@ -50,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "PYTHON_VERSION=3.${python3.sourceVersion.minor}"
>    ];
>  
> +  makeFlags = lib.optional stdenv.isDarwin "LDFLAGS=-Wl,-install_name,$(out)/lib/libPythonQt-Qt5-Python${python3.version}.dylib";

I think the issue there in libPython is a nix specific issue, see

>  '/libPythonQt-Qt5-Python3.11.3.dylib' (no such file)

no file should be written in "/" folder in nixbld. So when I see path like /Library/Framework I see a nix build-time error. It should perhaps be "$out/Library/Framework" maybe... it may not be the issue, it seems a bit truncated
