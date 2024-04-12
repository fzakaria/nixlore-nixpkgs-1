From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpoases: init at 3.2.1
Date: Fri, 12 Apr 2024 20:39:35 +0000
Message-ID: <298325.rc1563176050@nixpkgs.nixlore.dev>
In-Reply-To: <298325.patch.840f9efd770a@nixpkgs.nixlore.dev>
References: <298325@nixpkgs.nixlore.dev> <298325.patch.840f9efd770a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298325#discussion_r1563176050
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qp/qpoases/package.nix b/pkgs/by-name/qp/qpoases/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "qpoases";
> +  version = "3.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "coin-or";
> +    repo = finalAttrs.pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
