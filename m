From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Sun, 06 Oct 2024 04:28:40 +0000
Message-ID: <339384.rc1788869259@nixpkgs.nixlore.dev>
In-Reply-To: <339384.rc1776091030@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev> <339384.rc1776091030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#discussion_r1788869259
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -40,11 +40,22 @@ in buildNpmPackage rec {
> [...]
> +    # The native messaging manifest file (com.8bit.bitwarden.json) and
> +    # the generated autostart desktop entry need to have the path to
> +    # bitwarden-desktop, but since we use our own electron,
> +    # app.getPath("exe") == argv[0] => just electron.
> +    # This replaces all instances of app.getPath("exe") with the path
> +    # to our wrapper script.
> +    pushd apps/desktop/src/
> +    find . -type f -name '*.ts' -exec sed -i "s|app.getPath(\"exe\")|\"$out/bin/bitwarden\"|" {} \;

awesome, that's super clean. I'll add this in rn
