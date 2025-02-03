From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmputil: init at 0.1.3
Date: Mon, 03 Feb 2025 22:58:45 +0000
Message-ID: <367176.rc1940241755@nixpkgs.nixlore.dev>
In-Reply-To: <367176.patch.cbcd3121c93c@nixpkgs.nixlore.dev>
References: <367176@nixpkgs.nixlore.dev> <367176.patch.cbcd3121c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367176#discussion_r1940241755
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  postInstall = ''
> +    install -Dm 444 ${blackmagic.src}/driver/99-blackmagic.rules $out/lib/udev/rules.d/99-blackmagic.rules
> +  '';
> +
> +  meta = {
> +    description = "Black Magic Probe Firmware Manager";
> +    homepage = "https://github.com/blackmagic-debug/bmputil";
> +    license = lib.licenses.mit;

Please also add the Apache License 2.0
See https://github.com/blackmagic-debug/bmputil/blob/main/LICENSE
