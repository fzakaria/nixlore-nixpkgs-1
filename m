From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ollama: 0.1.24 -> 0.1.26
Date: Sat, 02 Mar 2024 14:20:16 +0000
Message-ID: <290363.rc1509976420@nixpkgs.nixlore.dev>
In-Reply-To: <290363.patch.b8d8c1f207a8@nixpkgs.nixlore.dev>
References: <290363@nixpkgs.nixlore.dev> <290363.patch.b8d8c1f207a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290363#discussion_r1509976420
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -16,12 +21,22 @@ in {
>            Specifies the bind address on which the ollama server HTTP interface listens.
>          '';
>        };
> +      acceleration = lib.mkOption {

hey, just a small comment. Should this default to config.cudaSupport or config.rocmSupport ?

You can do the same in ollama. Rather than having to make an override here for the ollamaPackage, you can make the build do the right thing if config.cudaSupport is enabled.

As you are the maintainer, I'll let you decide if you like this or not.
