From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: fix clipboard issue
Date: Sat, 27 Jan 2024 09:28:11 +0000
Message-ID: <284202.rc1468430175@nixpkgs.nixlore.dev>
In-Reply-To: <284202.patch.c313242fe83e@nixpkgs.nixlore.dev>
References: <284202@nixpkgs.nixlore.dev> <284202.patch.c313242fe83e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284202#discussion_r1468430175
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/micro/default.nix b/pkgs/applications/editors/micro/default.nix
> @@ -34,6 +34,15 @@ buildGoModule rec {
>      install -Dm644 assets/micro-logo-mark.svg $out/share/icons/hicolor/scalable/apps/micro.svg
>    '';
>  
> +  fixupPhase = ''

instead of overriding fixupPhase, you can set postFixup ( or preFixup not sure which one is better )
