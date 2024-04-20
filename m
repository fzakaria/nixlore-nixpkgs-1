From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lms: init at 3.51.1
Date: Sat, 20 Apr 2024 11:51:12 +0000
Message-ID: <305308.rc1573259804@nixpkgs.nixlore.dev>
In-Reply-To: <305308.patch.3e72972a25dc@nixpkgs.nixlore.dev>
References: <305308@nixpkgs.nixlore.dev> <305308.patch.3e72972a25dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305308#discussion_r1573259804
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    substituteInPlace $out/share/lms/lms.conf --replace \
> +      'approot = "/usr/share/lms/approot";' 'approot = "${placeholder "out"}/share/lms/approot";'
> +  '';
> +  # TODO: add some of the options
> +  meta = with lib; {
> +    homepage = "https://github.com/epoupon/lms";
> +    description = "Lightweight Music Server - Access your self-hosted music using a web interface";
> +    license = licenses.gpl3Plus; # FIXME: gpl3Plus or gpl3Only?

gpl3Plus, see https://github.com/epoupon/lms/blob/4e5a742441ce594209e2be4d79ffca35a95a8b0c/src/lms/main.cpp#L9
