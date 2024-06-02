From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Sun, 02 Jun 2024 21:23:28 +0000
Message-ID: <316730.rc1623654913@nixpkgs.nixlore.dev>
In-Reply-To: <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1623654913
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    ];
> +
> +    nativeBuildInputs = with pkgs; [
> +      gawk
> +      help2man
> +    ];
> +
> +    OPENSSL_DIR = lib.attrsets.getOutput "dev" pkgs.openssl;

By adding `pkg-config` to `nativeBuildInputs` and adding `openssl` to `buildInputs` the rust build can automatically discover the `openssl` package, making this part not needed.

(But if you really needed this, I'd recommend using `lib.getDev` and `lib.getLib` instead of `lib.attrsets.getOutput`)
