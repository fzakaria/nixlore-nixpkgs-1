From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Thu, 06 Mar 2025 09:02:26 +0000
Message-ID: <384691.rc1982960591@nixpkgs.nixlore.dev>
In-Reply-To: <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r1982960591
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -109,15 +109,15 @@ let
> [...]
> +        (lib.cmakeBool "bundle-qt-translations" false)
> +        (lib.cmakeBool "update" false)
> +        (lib.cmakeBool "overlay-xcompile" false)
> +        (lib.cmakeBool "oss" false)
> +        (lib.cmakeBool "warnings-as-errors" false) # conversion error workaround
>          (lib.cmakeBool "speechd" speechdSupport)
>          (lib.cmakeBool "pulseaudio" pulseSupport)
>          (lib.cmakeBool "pipewire" pipewireSupport)

Please restore the plain options again and remove lib.cmakeBool.
