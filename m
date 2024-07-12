From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssm-session-manager-plugin: migrate to buildGoModule
Date: Fri, 12 Jul 2024 20:37:35 +0000
Message-ID: <318850.rc1676437033@nixpkgs.nixlore.dev>
In-Reply-To: <318850.rc1674024789@nixpkgs.nixlore.dev>
References: <318850@nixpkgs.nixlore.dev> <318850.rc1674024789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318850#discussion_r1676437033
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssm-session-manager-plugin/package.nix b/pkgs/by-name/ss/ssm-session-manager-plugin/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    # - `rm -rf vendor`
> +    # - `go mod init github.com/aws/session-manager-plugin`
> +    # - `go mod tidy`
> +    # - `go get github.com/twinj/uuid@v0.0.0-20151029044442-89173bcdda19`
> +    # - `go mod tidy`
> +    # - `git checkout HEAD vendor`
> +    (fetchpatch {
> +      url = "https://github.com/aws/session-manager-plugin/commit/e246c4f87c1af78be5f5a76f79bd66c27d63918f.patch";

Using the upstream repo url is done on purpose, as the link won't go dead in case the fork is deleted.
