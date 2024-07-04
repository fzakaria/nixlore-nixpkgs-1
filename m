From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NOT FOR MERGE Ophcrack
Date: Thu, 04 Jul 2024 14:23:11 +0000
Message-ID: <324518.rc1665783031@nixpkgs.nixlore.dev>
In-Reply-To: <324518.rc1665441103@nixpkgs.nixlore.dev>
References: <324518@nixpkgs.nixlore.dev> <324518.rc1665441103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324518#discussion_r1665783031
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +        ]
> +      else
> +        [ "--disable-gui" ]
> +    );
> +
> +  postinstall = lib.optional enableGui ''
> +    wrapProgram $out/bin/ophcrack \
> +      --prefix PATH : "${libsForQt5.qtbase}/bin"

with this nix expression their wont be any need for the postinstall. i was experiencing this [error](https://discourse.nixos.org/t/appimage-run-fails-loading-qt-platform-plugin-xcb/29293?u=tochi4h4) before this solution.
