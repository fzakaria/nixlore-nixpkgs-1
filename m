From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivebox: fix build
Date: Sat, 09 Mar 2024 07:55:34 +0000
Message-ID: <294430.rc1518524230@nixpkgs.nixlore.dev>
In-Reply-To: <294430.patch.afaf0aaea1e7@nixpkgs.nixlore.dev>
References: <294430@nixpkgs.nixlore.dev> <294430.patch.afaf0aaea1e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294430#discussion_r1518524230
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
> @@ -43,8 +43,21 @@ let
> [...]
> +          self.shortuuid
> +          self.vobject
> +          self.werkzeug
> +        ];
> +
>          # possibly a real issue, but that version is not supported anymore
> -        disabledTests = [ "test_should_highlight_bash_syntax_without_name" ];
> +        doCheck = false;

If the tests are currently just broken, why adding to nativeCheckInputs?
