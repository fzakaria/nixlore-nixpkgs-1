From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cook-cli: init at 0.7.1
Date: Mon, 29 Jan 2024 16:39:19 +0000
Message-ID: <280610.rc1469875054@nixpkgs.nixlore.dev>
In-Reply-To: <280610.rc1469498322@nixpkgs.nixlore.dev>
References: <280610@nixpkgs.nixlore.dev> <280610.rc1469498322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280610#discussion_r1469875054
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nativeBuildInputs = [ pkg-config openssl ];
> +
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
> +
> +  postPatch = ''
> +    cp -r ${passthru.ui}/* "ui/public"

Yeah this makes sense. I had to do `rm -rf "ui/public"` before making the symbolic link.
