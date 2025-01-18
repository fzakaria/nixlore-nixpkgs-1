From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.llama-cpp-python: enable for Darwin
Date: Sat, 18 Jan 2025 02:54:31 +0000
Message-ID: <374698.rc1920935910@nixpkgs.nixlore.dev>
In-Reply-To: <374698.patch.888795187e29@nixpkgs.nixlore.dev>
References: <374698@nixpkgs.nixlore.dev> <374698.patch.888795187e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374698#discussion_r1920935910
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

the purpose of `tests.llama-cpp-python` was locally test cuda build. ofborg and hyrda don't build unfree software

so if we apply this change, it will no do anything other that just build llama-cpp-python
