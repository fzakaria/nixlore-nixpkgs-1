From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Tue, 16 Apr 2024 23:15:03 +0000
Message-ID: <302269.rc1568029784@nixpkgs.nixlore.dev>
In-Reply-To: <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1568029784
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    install -Dm755 sfill.1 $out/share/man/man1/sfill.1.gz
> +    install -Dm755 srm.1 $out/share/man/man1/srm.1.gz
> +    install -Dm755 smem.1 $out/share/man/man1/smem.1.gz
> +    install -Dm755 sswap.1 $out/share/man/man1/sswap.1.gz
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

`meta.platforms` is missing, probably should be set to `lib.platforms.unix` or `lib.platforms.all`.
