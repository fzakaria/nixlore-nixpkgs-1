From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] manifest-tool: fix static build and update 2.0.6 -> 2.1.5
Date: Sun, 07 Jan 2024 21:14:38 +0000
Message-ID: <279451.rc1444073843@nixpkgs.nixlore.dev>
In-Reply-To: <279451.patch.e29446a630bd@nixpkgs.nixlore.dev>
References: <279451@nixpkgs.nixlore.dev> <279451.patch.e29446a630bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279451#discussion_r1444073843
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/manifest-tool/default.nix b/pkgs/development/tools/manifest-tool/default.nix
> @@ -29,14 +28,23 @@ buildGoModule rec {
> [...]
> -  GO_EXTLINK_ENABLED = if stdenv.hostPlatform.isStatic then "0" else "1";
> -  ldflags = lib.optionals stdenv.hostPlatform.isStatic [ "-w" "-extldflags" "-static" ];
> -  tags = lib.optionals stdenv.hostPlatform.isStatic [ "netgo" ];
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +    "-X main.gitCommit=${builtins.readFile "${src}/.git-revision"}"

Looks like an IFD?
