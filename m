From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brickstore: init at 0-unstable-2024-05-02
Date: Mon, 13 May 2024 12:20:00 +0000
Message-ID: <309937.rc1598378162@nixpkgs.nixlore.dev>
In-Reply-To: <309937.patch.73616685c5cc@nixpkgs.nixlore.dev>
References: <309937@nixpkgs.nixlore.dev> <309937.patch.73616685c5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309937#discussion_r1598378162
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brickstore/package.nix b/pkgs/by-name/br/brickstore/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "brickstore";
> +  version = "0-unstable-2024-05-02";
> +
> +  src = fetchFromGitHub {
> +    owner = "rgriebl";
> +    repo = finalAttrs.pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
