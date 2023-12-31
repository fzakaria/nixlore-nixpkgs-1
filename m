From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix cuda support
Date: Sun, 31 Dec 2023 17:23:43 +0000
Message-ID: <277709.rc1438911133@nixpkgs.nixlore.dev>
In-Reply-To: <277709.rc1438870850@nixpkgs.nixlore.dev>
References: <277709@nixpkgs.nixlore.dev> <277709.rc1438870850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277709#discussion_r1438911133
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

But also this `meta.broken` wasn't introduced by your PR and you don't necessarily have to fix it here. If you choose not to, would be nice to open an issue
