From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama,llama-cpp: update ollama and fix llama-cpp shared libs on darwin
Date: Fri, 16 Feb 2024 00:16:03 +0000
Message-ID: <289165.rc1491815819@nixpkgs.nixlore.dev>
In-Reply-To: <289165.patch.e9b22ae2340e@nixpkgs.nixlore.dev>
References: <289165@nixpkgs.nixlore.dev> <289165.patch.e9b22ae2340e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289165#discussion_r1491815819
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -1,36 +1,55 @@
> [...]
>  }:
>  
> -buildGoModule rec {
> +let
> +  version = "0.1.25";
> +  llama_lib = (llama-cpp.override {
> +      static = false;
> +    }).overrideDerivation (oldAttrs: {

We *could* also override the version here to match ollama's vendoring. Things seem to work though. I'm happy to go either way.
