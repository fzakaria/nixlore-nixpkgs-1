From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: init at 0.1.4
Date: Wed, 26 Feb 2025 15:26:28 +0000
Message-ID: <382902.rc1971819222@nixpkgs.nixlore.dev>
In-Reply-To: <382902.patch.0012df53404c@nixpkgs.nixlore.dev>
References: <382902@nixpkgs.nixlore.dev> <382902.patch.0012df53404c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382902#discussion_r1971819222
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +        # This is the last version to support swift tools 5.8 which is newest version supported by nixpkgs:
> +        # https://github.com/apple/swift-crypto/commit/35703579f63c2518fc929a1ce49805ba6134137c
> +        rev = "3.7.1";
> +        hash = "sha256-zxmHxTryAezgqU5qjXlFFThJlfUsPxb1KRBan4DSm9A=";
> +      };
> +    in
> +    ''
> +      ln -s ${swift-crypto} swift-crypto

Just to point out: this will create a symlink to a store path that's _read-only_, so if you need to patch the code, that's not possible with this way. (not sure if that's a problem here, I don't know anything about swift, just mentioning it for reference)
