From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edmarketconnector: init at 5.13.1
Date: Sat, 17 May 2025 12:35:13 +0000
Message-ID: <386646.rc2094112493@nixpkgs.nixlore.dev>
In-Reply-To: <386646.rc2094060189@nixpkgs.nixlore.dev>
References: <386646@nixpkgs.nixlore.dev> <386646.rc2094060189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386646#discussion_r2094112493
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edmarketconnector/package.nix b/pkgs/by-name/ed/edmarketconnector/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    extraLibs = with python3.pkgs; [
> +      tkinter
> +      requests
> +      pillow
> +      (watchdog.overrideAttrs {
> +        disabledTests = [
> +          "test_select_fd"
> +        ];

If fails because it exhausts the filesystem descriptors. I think I had a comment there but I may have accidentally nuked that commit as I switched devices.

https://github.com/gorakhargosh/watchdog/issues/1095
