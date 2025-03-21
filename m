From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] intel-compute-runtime: 24.52.32224.5 -> 25.09.32961.5
Date: Fri, 21 Mar 2025 01:55:09 +0000
Message-ID: <390376.rc2006720387@nixpkgs.nixlore.dev>
In-Reply-To: <390376.rc1998834334@nixpkgs.nixlore.dev>
References: <390376@nixpkgs.nixlore.dev> <390376.rc1998834334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390376#discussion_r2006720387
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

We can't do that. Intel has specific patches on that branch which are more or less required for this to work correctly. We cannot just dismiss them.
