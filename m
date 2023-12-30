From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix cuda support
Date: Sat, 30 Dec 2023 18:07:58 +0000
Message-ID: <277709.rc1438673018@nixpkgs.nixlore.dev>
In-Reply-To: <277709.patch.47fc482e58db@nixpkgs.nixlore.dev>
References: <277709@nixpkgs.nixlore.dev> <277709.patch.47fc482e58db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277709#discussion_r1438673018
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -17,30 +17,34 @@
> [...]
>  , pkg-config
>  }:
>  
>  assert lib.assertMsg
> -  (lib.count lib.id [openclSupport openblasSupport rocmSupport] == 1)
> -  "llama-cpp: exactly one  of openclSupport, openblasSupport and rocmSupport should be enabled";
> +  (lib.count lib.id [openclSupport openblasSupport rocmSupport cudaSupport] == 1)
> +  "llama-cpp: exactly one  of openclSupport, openblasSupport, cudaSupport and rocmSupport should be enabled";

Better moved to `meta.broken = ...`. Assertions are sometimes justifiable but most of the time they just break evaluation and are hard to debug
