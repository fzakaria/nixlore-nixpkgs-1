From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Mon, 28 Oct 2024 00:09:44 +0000
Message-ID: <345140.rc1818222131@nixpkgs.nixlore.dev>
In-Reply-To: <345140.rc1818218921@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev> <345140.rc1818218921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#discussion_r1818222131
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/positron/package.nix b/pkgs/by-name/po/positron/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +  unpackPhase = lib.optionals stdenv.hostPlatform.isLinux ''
> +    dpkg-deb --fsys-tarfile $src | tar -x --no-same-owner
> +    mkdir -p $out/share
> +  '';
> +
> +  installPhase =
> +    if stdenv.hostPlatform.isDarwin then

Woops this is wrong, but you get the idea (run the hooks).
