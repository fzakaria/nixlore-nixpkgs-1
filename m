From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-gr: init at 1.0.3
Date: Wed, 03 Apr 2024 22:24:06 +0000
Message-ID: <301371.rc1550594135@nixpkgs.nixlore.dev>
In-Reply-To: <301371.patch.1f0dcbf5fb55@nixpkgs.nixlore.dev>
References: <301371@nixpkgs.nixlore.dev> <301371.patch.1f0dcbf5fb55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301371#discussion_r1550594135
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-gr/package.nix b/pkgs/by-name/gi/git-gr/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  nativeBuildInputs =
> +    [ installShellFiles ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      libiconv
> +      darwin.apple_sdk.frameworks.CoreServices
> +    ];
> +
> +  preFixup = lib.optionalString canRunGitGr ''

wouldn't installation of various stuff be done in `postInstall` ?
