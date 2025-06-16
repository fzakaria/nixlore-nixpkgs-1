From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbguard-notifier: 0.1.0 -> 0.1.1
Date: Mon, 16 Jun 2025 21:15:14 +0000
Message-ID: <417086.rc2150901736@nixpkgs.nixlore.dev>
In-Reply-To: <417086.patch.b49208bf55e4@nixpkgs.nixlore.dev>
References: <417086@nixpkgs.nixlore.dev> <417086.patch.b49208bf55e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417086#discussion_r2150901736
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbguard-notifier/package.nix b/pkgs/by-name/us/usbguard-notifier/package.nix
> @@ -13,32 +12,29 @@
> [...]
> -      hash = "sha256-2q/qD6yEQUPxA/UutGIZKFJ3hHJ8ZlGMZI1wJyMRbmo=";
> -    })
> -  ];
> +  postPatch = ''
> +    substituteInPlace configure.ac \
> +      --replace-fail 'AC_MSG_FAILURE([Cannot detect the systemd system unit dir])' \
> +        'systemd_unit_dir="$out/lib/systemd/user"'
> +  '';

Does setting `systemd_unit_dir=...` in `configureFlags` work?
