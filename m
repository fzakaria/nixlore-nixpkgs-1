From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix ollama gpu acceleration
Date: Wed, 15 Jan 2025 17:56:16 +0000
Message-ID: <373924.rc1917113549@nixpkgs.nixlore.dev>
In-Reply-To: <373924.rc1915909569@nixpkgs.nixlore.dev>
References: <373924@nixpkgs.nixlore.dev> <373924.rc1915909569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373924#discussion_r1917113549
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -199,6 +199,13 @@ goBuild {
>        make ${dist_cmd} -j $NIX_BUILD_CORES
>      '';
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''

Yeah, accel flag checking approach means CPU ollama build on this PR is missing `cpu_avx`/`cpu_avx2` :sweat_smile: 

```
$ nix build github:nixos/nixpkgs/5e728b154d0e0f25cbc8f05b7006d001f20df52e#ollama
$ ls result/lib/ollama/runners
ls: cannot access 'result/lib/ollama/runners': No such file or directory
```
