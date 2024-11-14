From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 10:42:33 +0000
Message-ID: <355785.rc1841999207@nixpkgs.nixlore.dev>
In-Reply-To: <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1841999207
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/porn-vault" \
> +      --prefix PATH : "${izzy}/bin:${ffmpeg}/bin:${imagemagick}/bin"
> +  '';
> +
> +  runScript = writeShellScript "porn-vault.sh" ''

I don't think `runScript` is a thing outside of `buildFHSUserEnv`, this probably does nothing?
