From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mmdebstrap: init at 1.4.0
Date: Sun, 26 Nov 2023 19:05:11 +0000
Message-ID: <270095.rc1405461107@nixpkgs.nixlore.dev>
In-Reply-To: <270095.rc1405402711@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev> <270095.rc1405402711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095#discussion_r1405461107
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/debian-archive-keyring/package.nix b/pkgs/by-name/de/debian-archive-keyring/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    gnupg
> +    jetring
> +  ];
> +
> +  makeFlags = [
> +    "DESTDIR=${placeholder "out"}"

This is way worse. Nixpkgs does not install under `$out/usr`.
This is a case for patching or manual copy.
