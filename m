From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Wed, 25 Sep 2024 23:26:54 +0000
Message-ID: <339384.rc1776096774@nixpkgs.nixlore.dev>
In-Reply-To: <339384.rc1776091030@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev> <339384.rc1776091030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#discussion_r1776096774
X-GitHub-Login: amarshall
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

Actually, I think the docs are outdated and the shell makeWrapper does support it (though maybe there’s still some difference). Question is then: how is Electron getting the wrong exe path?
