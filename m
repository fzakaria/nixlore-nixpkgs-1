From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: 0.4.3 -> unstable-2023-12-30
Date: Sat, 30 Dec 2023 11:49:32 +0000
Message-ID: <277367.rc1438570836@nixpkgs.nixlore.dev>
In-Reply-To: <277367.patch.9d764b9e6bd4@nixpkgs.nixlore.dev>
References: <277367@nixpkgs.nixlore.dev> <277367.patch.9d764b9e6bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277367#discussion_r1438570836
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsignal-ffi/package.nix b/pkgs/by-name/li/libsignal-ffi/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cargo build --release -p libsignal-ffi
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/lib
> +    mv target/release/libsignal_ffi.a $out/lib/

`buildRustPackage` should be able to do that on its own actually.
