From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] manifest-tool: fix static build and update 2.0.6 -> 2.1.5
Date: Mon, 08 Jan 2024 09:50:53 +0000
Message-ID: <279451.rc1444365251@nixpkgs.nixlore.dev>
In-Reply-To: <279451.rc1444073843@nixpkgs.nixlore.dev>
References: <279451@nixpkgs.nixlore.dev> <279451.rc1444073843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279451#discussion_r1444365251
X-GitHub-Login: tricktron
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

@wegank Thanks for the info.  I removed the IFD again as you suggested.
