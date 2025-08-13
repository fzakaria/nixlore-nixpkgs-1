From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Wed, 13 Aug 2025 00:50:34 +0000
Message-ID: <417062.rc2271814101@nixpkgs.nixlore.dev>
In-Reply-To: <417062.patch.854b1ada11a6@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.patch.854b1ada11a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2271814101
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krunkit/package.nix b/pkgs/by-name/kr/krunkit/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  makeFlags = [
> +    "LIBKRUN_EFI=${libkrun-efi}/lib/libkrun-efi.dylib"
> +    "PREFIX=${placeholder "out"}"
> +  ];
> +
> +  dontStrip = true;
> +
> +  postFixup = ''

I think you can use `fixDarwinDylibNames` in the library instead.
