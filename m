From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panvimdoc: init at 4.0.1
Date: Sun, 23 Jun 2024 01:44:43 +0000
Message-ID: <321839.rc1649835120@nixpkgs.nixlore.dev>
In-Reply-To: <321839.patch.2725312e0301@nixpkgs.nixlore.dev>
References: <321839@nixpkgs.nixlore.dev> <321839.patch.2725312e0301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321839#discussion_r1649835120
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panvimdoc/package.nix b/pkgs/by-name/pa/panvimdoc/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = [ makeWrapper ];
> +
> +  buildPhase = ''
> +    install -Dm444 scripts/* -t $out/share/scripts
> +    install -Dm444 lib/* -t $out/share/lib
> +    install -Dm755 panvimdoc.sh -t $out/share
> +    mkdir -p $out/bin
> +    makeWrapper $out/share/panvimdoc.sh $out/bin/panvimdoc --prefix PATH : ${

this should be in postFixup
