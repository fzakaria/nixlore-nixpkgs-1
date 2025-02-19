From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopass-jsonapi: add native messaging manifest
Date: Wed, 19 Feb 2025 23:32:24 +0000
Message-ID: <381123.rc1962529151@nixpkgs.nixlore.dev>
In-Reply-To: <381123.rc1959568058@nixpkgs.nixlore.dev>
References: <381123@nixpkgs.nixlore.dev> <381123.rc1959568058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381123#discussion_r1962529151
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
> @@ -42,50 +87,28 @@ buildGoModule rec {
> [...]
> +  postInstall = ''
>      # Generate native messaging manifests for Chrome and Firefox.
> -    # It would be nicer to not do that in the fixupPhase but `gopass-jsonapi configure`
> -    # is run which relies on on the wrapped `gopass-jsonapi`.
>      export HOME=$(mktemp -d)
>      ${gnupg}/bin/gpg --batch --passphrase "" --quick-generate-key "user <user@localhost>"
>      ${gopass}/bin/gopass setup --name "user" --email "user@localhost"
> +    ${lib.concatMapStrings (browser: createNativeMessagingManifest { inherit browser; }) [

`sponge` does not seem to be part of `stdenv` so I would avoid it.
