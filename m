From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rescrobbled: init at 0.7.1
Date: Mon, 18 Dec 2023 15:36:11 +0000
Message-ID: <274553.rc1430317082@nixpkgs.nixlore.dev>
In-Reply-To: <274553.patch.01bc4d1e857f@nixpkgs.nixlore.dev>
References: <274553@nixpkgs.nixlore.dev> <274553.patch.01bc4d1e857f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274553#discussion_r1430317082
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rescrobbled/package.nix b/pkgs/by-name/re/rescrobbled/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cargoLock.lockFile = src + "/Cargo.lock";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl dbus ];
> +
> +  checkFlags = [
> +    "--skip=filter::tests::test_filter_script"

For the script you can just patch the path: https://github.com/NixOS/nixpkgs/pull/153392/files#diff-5b60f7aa0239041e4bdb4c6be0ba2a3fa11e5ce0ebd67e7cf31e2c9d258713e3R32
