From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] intel-compute-runtime: 24.52.32224.5 -> 25.09.32961.5
Date: Mon, 24 Mar 2025 10:08:03 +0000
Message-ID: <390376.rc2009859764@nixpkgs.nixlore.dev>
In-Reply-To: <390376.rc1998834334@nixpkgs.nixlore.dev>
References: <390376@nixpkgs.nixlore.dev> <390376.rc1998834334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390376#discussion_r2009859764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
> @@ -48,10 +48,10 @@ let
> [...]
>        }
>      else if llvmMajor == "14" then
> -      {
> -        version = "14.0.0+unstable-2024-07-15";
> -        rev = "2823e7052b7999c10fff63bc8089e5aa205716f4";
> -        hash = "sha256-8/4B74hYge6WiH7PzRGEgE3W7f9IkQ4VMmfkWKYA/l4=";
> +      rec {
> +        version = "14.0.10";

I am not sure if the extra fixes would break something. That part was especially hairy in the past 😅 

I usually take a look at and see how far it is off. Right now it is not that bad but sometimes it is like 20 commits and I myself cannot asset if any of those commits are relevant for the intel tools. :/
https://github.com/KhronosGroup/SPIRV-LLVM-Translator/compare/llvm_release_140
