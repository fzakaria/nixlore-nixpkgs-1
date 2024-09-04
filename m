From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Wed, 04 Sep 2024 20:57:36 +0000
Message-ID: <339384.rc1744464437@nixpkgs.nixlore.dev>
In-Reply-To: <339384.patch.4cc4fd6ff1b9@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev> <339384.patch.4cc4fd6ff1b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#discussion_r1744464437
X-GitHub-Login: amarshall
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

What happens when this changes?

- Does Bitwarden Desktop correctly overwrite the output file with its new path?
- Does the browser that’s already been running it handle the path being changed while running?
