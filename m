From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ophcrack-gui: init at 3.8.0
Date: Mon, 08 Jul 2024 22:36:38 +0000
Message-ID: <290496.rc1669406801@nixpkgs.nixlore.dev>
In-Reply-To: <290496.rc1557165087@nixpkgs.nixlore.dev>
References: <290496@nixpkgs.nixlore.dev> <290496.rc1557165087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290496#discussion_r1669406801
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  buildPhase = ''
> +    make
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/ophcrack \
> +      --prefix PATH : "${libsForQt5.qtbase}/bin"

i think this postInstall not needed anymore
