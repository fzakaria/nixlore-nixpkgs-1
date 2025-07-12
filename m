From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyportal: init at 0.5.31+73
Date: Sat, 12 Jul 2025 04:57:56 +0000
Message-ID: <422504.rc2202321729@nixpkgs.nixlore.dev>
In-Reply-To: <422504.rc2202313184@nixpkgs.nixlore.dev>
References: <422504@nixpkgs.nixlore.dev> <422504.rc2202313184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422504#discussion_r2202321729
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anyportal/package.nix b/pkgs/by-name/an/anyportal/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +        --dart_out=grpc:lib/generated/grpc/v2ray-core \
> +        --proto_path=third_party/v2ray-core \
> +        $(find third_party/v2ray-core -name "*.proto")
> +    ''
> +    + lib.optionalString (targetFlutterPlatform == "web") ''
> +      cp ${sqlite3-wasm} web/sqlite3.wasm
> +      cp ${drift_worker-js} web/drift_worker.js
> +    '';

Then please add a comment so we know this is intentionally unused.
