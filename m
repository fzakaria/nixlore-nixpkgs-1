From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yalc: migrate from nodePackages
Date: Thu, 24 Oct 2024 13:31:21 +0000
Message-ID: <323301.rc1815000682@nixpkgs.nixlore.dev>
In-Reply-To: <323301.patch.7614e2c62f4a@nixpkgs.nixlore.dev>
References: <323301@nixpkgs.nixlore.dev> <323301.patch.7614e2c62f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323301#discussion_r1815000682
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yalc/package.nix b/pkgs/by-name/ya/yalc/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  postInstall = ''
> +    substituteInPlace $out/bin/yalc \
> +      --replace-fail "/usr/bin/env node" "${lib.getExe nodejs}"
> +    chmod +x $out/libexec/yalc/deps/yalc/src/yalc.js
> +  '';
> +
> +  meta = with lib; {

Double check your meta section, seems to reference a completely different package `rtlcss`.
