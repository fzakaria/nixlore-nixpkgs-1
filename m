From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 1.0.0-beta.4 -> 1.0.0
Date: Mon, 09 Dec 2024 22:14:30 +0000
Message-ID: <363649.rc1876837740@nixpkgs.nixlore.dev>
In-Reply-To: <363649.patch.12683c7c0606@nixpkgs.nixlore.dev>
References: <363649@nixpkgs.nixlore.dev> <363649.patch.12683c7c0606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363649#discussion_r1876837740
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/himalaya/package.nix b/pkgs/by-name/hi/himalaya/package.nix
> @@ -3,65 +3,71 @@
> [...]
> -    ++ lib.optional (builtins.elem "notmuch" buildFeatures) notmuch
> -    ++ lib.optional (builtins.elem "pgp-gpg" buildFeatures) gpgme;
> +    ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk
> +    ++ lib.optional (builtins.elem "notmuch" withFeatures) notmuch
> +    ++ lib.optional (builtins.elem "pgp-gpg" withFeatures) gpgme;
> +
> +  # most of the tests are lib side
> +  doCheck = false;

Is this reason to disable them entirely?
