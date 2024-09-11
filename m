From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Wed, 11 Sep 2024 22:54:37 +0000
Message-ID: <339384.rc1755783898@nixpkgs.nixlore.dev>
In-Reply-To: <339384.rc1744464437@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev> <339384.rc1744464437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#discussion_r1755783898
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -39,11 +39,19 @@ in buildNpmPackage rec {
> [...]
>      rm -r bitwarden_license
> +
> +    # The native messaging manifest file (com.8bit.bitwarden.json) needs to
> +    # have the path to bitwarden-desktop, but since we use our own electron,
> +    # this.exePath == app.getPath('exe') == argv[0] => just electron.
> +    # Now it points to the full wrapper script.
> +    substituteInPlace apps/desktop/src/main/native-messaging.main.ts \
> +      --replace-fail "return this.exePath;" "return \"$out/bin/bitwarden\";"

I assume you're talking about when the manifest file contents change; in that case, yes bitwarden overrites the old manifest file (see `removeManifests()` [here](https://github.com/bitwarden/clients/blob/35f4b4c7ac3fcfcdca7cea818113595ffa6975f0/apps/desktop/src/main/native-messaging.main.ts#L244)), and I believe the running browser does correctly handle the file changing (I remember not having to restart my browser while testing). Let me know if I misinterpreted your comment though
