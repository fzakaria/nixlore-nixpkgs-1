From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pd-else: init at 1.0-rc13
Date: Mon, 02 Jun 2025 04:26:08 +0000
Message-ID: <413095.rc2120015136@nixpkgs.nixlore.dev>
In-Reply-To: <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
References: <413095@nixpkgs.nixlore.dev> <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413095#discussion_r2120015136
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd-else/package.nix b/pkgs/by-name/pd/pd-else/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    "-DUSE_LTO=ON"
> +    "-DOPENSSL_CRYPTO_LIBRARY=${openssl.out}/lib/libcrypto.so"
> +    "-DOPENSSL_SSL_LIBRARY=${openssl.out}/lib/libssl.so"
> +  ];
> +
> +  postInstall = ''
> +    mv else/ $out/else/
> +    rm -rf $out/include/ $out/lib/

The postInstall step removes the include and lib directories. If this is intended to avoid shipping development artifacts, please document the rationale to help future maintainers understand this decision.
