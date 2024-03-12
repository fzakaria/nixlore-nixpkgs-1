From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbpoll: init at 1.5
Date: Tue, 12 Mar 2024 20:59:12 +0000
Message-ID: <295281.rc1522105429@nixpkgs.nixlore.dev>
In-Reply-To: <295281.patch.81401567b710@nixpkgs.nixlore.dev>
References: <295281@nixpkgs.nixlore.dev> <295281.patch.81401567b710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295281#discussion_r1522105429
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mb/mbpoll/package.nix b/pkgs/by-name/mb/mbpoll/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "mbpoll";
> +  version = "1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "epsilonrt";
> +    repo = "mbpoll";
> +    rev = "v${version}";
> +    sha256 = "sha256-rHjLDgfKtpREemttWt0pr7VtBjwZCSplUR4OWNBVW0c=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
