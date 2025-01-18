From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.llama-cpp-python: enable for Darwin
Date: Sat, 18 Jan 2025 05:11:19 +0000
Message-ID: <374698.rc1920964456@nixpkgs.nixlore.dev>
In-Reply-To: <374698.rc1920935910@nixpkgs.nixlore.dev>
References: <374698@nixpkgs.nixlore.dev> <374698.rc1920935910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374698#discussion_r1920964456
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
> @@ -99,7 +105,9 @@ buildPythonPackage rec {
>  
>    passthru = {
>      updateScript = gitUpdater { rev-prefix = "v"; };
> -    tests.llama-cpp-python = llama-cpp-python.override { cudaSupport = true; };
> +    tests.llama-cpp-python = llama-cpp-python.override {

it's common and ok to leave as it is, it's just relies on knowledge that unfree software is skipped by ofborg and therefore `tests.llama-cpp-python` will look like passing on ofborg

or as you suggested, only set `tests.llama-cpp-python` for linux platforms
