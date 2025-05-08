From: "srieger1" <srieger1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] containerlab: fix version definition in LDFLAGS
Date: Thu, 08 May 2025 20:01:36 +0000
Message-ID: <404091.rc2080386791@nixpkgs.nixlore.dev>
In-Reply-To: <404091.rc2072587389@nixpkgs.nixlore.dev>
References: <404091@nixpkgs.nixlore.dev> <404091.rc2072587389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404091#discussion_r2080386791
X-GitHub-Login: srieger1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/containerlab/package.nix b/pkgs/by-name/co/containerlab/package.nix
> @@ -23,9 +23,9 @@ buildGoModule rec {
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X github.com/srl-labs/containerlab/cmd.version=${version}"
> -    "-X github.com/srl-labs/containerlab/cmd.commit=${src.rev}"
> -    "-X github.com/srl-labs/containerlab/cmd.date=1970-01-01T00:00:00Z"
> +    "-X github.com/srl-labs/containerlab/cmd/version.Version=${version}"

Good point! I thought the maintainer @aaronjheng might want to take a look at the version check, but I can also implement it and push it to the PR. containerlab needs `containerlab version` and not `--version`, but it seams like this could be adapted using `versionCheckProgramArg`
