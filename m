From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Wed, 13 Aug 2025 01:21:04 +0000
Message-ID: <417062.rc2271859786@nixpkgs.nixlore.dev>
In-Reply-To: <417062.patch.854b1ada11a6@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.patch.854b1ada11a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2271859786
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krunkit/package.nix b/pkgs/by-name/kr/krunkit/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  buildInputs = [
> +    libepoxy
> +    libkrun-efi
> +  ];
> +
> +  makeFlags = [
> +    "LIBKRUN_EFI=${libkrun-efi}/lib/libkrun-efi.dylib"

I believe you won't need this one if you `fixDarwinDylibNames` in the library.
