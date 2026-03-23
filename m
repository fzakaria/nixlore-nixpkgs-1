From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Mon, 23 Mar 2026 23:22:21 +0000
Message-ID: <371556.rc2978160609@nixpkgs.nixlore.dev>
In-Reply-To: <371556.patch.ec9cfd46f1e9@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev> <371556.patch.ec9cfd46f1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#discussion_r2978160609
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifiman/package.nix b/pkgs/by-name/wi/wifiman/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +      ];
> +    in
> +    ''
> +      runHook preInstall
> +
> +      mv usr $out
> +
> +      # The daemon resolves /proc/self/exe to find its working directory and

This doesn't really make sense? How does the upstream deb package handle this, I see the binary is simply installed to `usr/lib/wifiman-desktop/wifiman-desktopd`
