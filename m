From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-v5: init at 0.8.2
Date: Tue, 05 Nov 2024 23:54:06 +0000
Message-ID: <353564.rc1830223020@nixpkgs.nixlore.dev>
In-Reply-To: <353564.rc1829536739@nixpkgs.nixlore.dev>
References: <353564@nixpkgs.nixlore.dev> <353564.rc1829536739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353564#discussion_r1830223020
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-v5/package.nix b/pkgs/by-name/ca/cargo-v5/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    dbus
> +    udev
> +    openssl
> +  ];
> +

Unfortunately this doesn't seem to be possible because you need to pass two arguments (first `v5`, then `--version`) to get the binary to print its version, and `versionCheckHook` doesn't support this.
