From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.2.4 -> 9.0.0
Date: Tue, 14 May 2024 09:54:09 +0000
Message-ID: <298097.rc1599736670@nixpkgs.nixlore.dev>
In-Reply-To: <298097.rc1599721281@nixpkgs.nixlore.dev>
References: <298097@nixpkgs.nixlore.dev> <298097.rc1599721281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298097#discussion_r1599736670
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solo5/package.nix b/pkgs/by-name/so/solo5/package.nix
> @@ -59,6 +59,8 @@ in stdenv.mkDerivation {
>    checkPhase = ''
>      runHook preCheck
>      patchShebangs tests
> +    substituteInPlace scripts/virtio-run/solo5-virtio-run.sh \
> +      --replace-fail "-no-acpi" "-machine acpi=off"

Solo5/solo5#579
