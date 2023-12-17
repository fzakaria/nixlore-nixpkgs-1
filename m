From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetexpander: init at 1.0.1
Date: Sun, 17 Dec 2023 02:00:43 +0000
Message-ID: <269750.rc1428986099@nixpkgs.nixlore.dev>
In-Reply-To: <269750.patch.e476dfaab356@nixpkgs.nixlore.dev>
References: <269750@nixpkgs.nixlore.dev> <269750.patch.e476dfaab356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269750#discussion_r1428986099
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snippetexpandergui/package.nix b/pkgs/by-name/sn/snippetexpandergui/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/snippetexpandergui \
> +      --prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}
> +  '';
> +
> +  doCheck = false;

Please comment why the checks are disabled.
