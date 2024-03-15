From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale-ls: init at 0.3.7
Date: Fri, 15 Mar 2024 15:01:49 +0000
Message-ID: <288450.rc1526424464@nixpkgs.nixlore.dev>
In-Reply-To: <288450.patch.96bda55d8111@nixpkgs.nixlore.dev>
References: <288450@nixpkgs.nixlore.dev> <288450.patch.96bda55d8111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288450#discussion_r1526424464
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vale-ls/package.nix b/pkgs/by-name/va/vale-ls/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  # The following tests are reaching to the network.
> +  checkFlags = [
> +    "--skip=vale::tests"
> +  ];
> +
> +  cargoHash = "sha256-QEU9e8KTAnLD9ykV+C87iVKojX2aEDRwocwvZcxpOU8=";
> +  cargoPatches = [ ./0001-Update-dependencies.patch ];

Instead of patching `Cargo.toml` to remove the `vendored` feature flag from `openssl`, can we set the `OPENSSL_NO_VENDOR` environment variable at build time? Seems easier than maintaining a patch and regenerating the lockfile every time there's a release.

From the [relevant documentation](https://docs.rs/openssl/latest/openssl/#manual):

> `OPENSSL_NO_VENDOR` - If set, always find OpenSSL in the system, even if the vendored feature is enabled.
