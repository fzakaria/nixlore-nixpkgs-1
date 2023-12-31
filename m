From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix cuda support
Date: Sun, 31 Dec 2023 11:49:40 +0000
Message-ID: <277709.rc1438870850@nixpkgs.nixlore.dev>
In-Reply-To: <277709.patch.47fc482e58db@nixpkgs.nixlore.dev>
References: <277709@nixpkgs.nixlore.dev> <277709.patch.47fc482e58db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277709#discussion_r1438870850
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -140,7 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.mit;
>      mainProgram = "llama-cpp-main";
>      maintainers = with maintainers; [ dit7ya elohmeier ];
> -    broken = stdenv.isDarwin && stdenv.isx86_64;
> +    broken = (effectiveStdenv.isDarwin && effectiveStdenv.isx86_64) || lib.count lib.id [openclSupport openblasSupport rocmSupport cudaSupport] == 0;

> x86_64-darwin

Wait is that right? At least the build works fine in the upstream flake, not sure about the runtime
