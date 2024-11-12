From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy: fix defaultGuiType option
Date: Tue, 12 Nov 2024 02:11:16 +0000
Message-ID: <355196.rc1837389610@nixpkgs.nixlore.dev>
In-Reply-To: <355196.patch.45f9734009c5@nixpkgs.nixlore.dev>
References: <355196@nixpkgs.nixlore.dev> <355196.patch.45f9734009c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355196#discussion_r1837389610
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/ventoy/package.nix b/pkgs/by-name/ve/ventoy/package.nix
> @@ -28,14 +28,12 @@
> [...]
> -, withQt5 ? false
> +, withGtk3 ? defaultGuiType == "gtk3"
> +, withQt5 ? defaultGuiType == "qt5"
>  , libsForQt5
>  }:
>  
>  assert lib.elem defaultGuiType [ "" "gtk3" "qt5" ];
> -assert defaultGuiType == "gtk3" -> withGtk3;

The asserts should be kept, given that the user can possibly set the inputs in weird ways.
