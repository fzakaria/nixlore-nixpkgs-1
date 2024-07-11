From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssm-session-manager-plugin: migrate to buildGoModule
Date: Thu, 11 Jul 2024 13:31:22 +0000
Message-ID: <318850.rc1674024789@nixpkgs.nixlore.dev>
In-Reply-To: <318850.patch.bbb49863d9b7@nixpkgs.nixlore.dev>
References: <318850@nixpkgs.nixlore.dev> <318850.patch.bbb49863d9b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318850#discussion_r1674024789
X-GitHub-Login: amarshall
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

Using commit references that aren’t actually from the upstream repo is misleading (while it’s somewhat called out in the comment, see also https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-626566603). Please either use the URL for the actual repo it is from, or (IMO preferably) vendor the patch. IMO vendoring is preferred as it is less likely to become a dead link and it’s easier for maintainers or updateScripts to update.
