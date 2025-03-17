From: "KarlEricsson" <KarlEricsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-outdated: 0.16.0 -> 0.17.0
Date: Mon, 17 Mar 2025 11:45:35 +0000
Message-ID: <390536.rc1998558461@nixpkgs.nixlore.dev>
In-Reply-To: <390536.rc1998058757@nixpkgs.nixlore.dev>
References: <390536@nixpkgs.nixlore.dev> <390536.rc1998058757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390536#discussion_r1998558461
X-GitHub-Login: KarlEricsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-outdated/default.nix b/pkgs/development/tools/rust/cargo-outdated/default.nix
> @@ -1,40 +1,27 @@
> [...]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -      curl
> -      CoreFoundation
> -      CoreServices
> -      Security
> -      SystemConfiguration
> -    ];
> +  buildInputs = [ openssl ];

Yes this is my understanding. The default version apple-sdk is included in stdenv since https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295 (see also https://github.com/NixOS/nixpkgs/issues/354146). The issues with using system curl on darwin seems to be resolved from what I could find in the cargo-outdated and curl-sys repos and it works on my darwin system both with nix curl and system curl. But I can re-add curl as an optional buildInput on darwin if you want?
