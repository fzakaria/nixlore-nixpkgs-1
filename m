From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: support wayland
Date: Wed, 24 Apr 2024 15:33:59 +0000
Message-ID: <306362.rc1578097126@nixpkgs.nixlore.dev>
In-Reply-To: <306362.rc1577975905@nixpkgs.nixlore.dev>
References: <306362@nixpkgs.nixlore.dev> <306362.rc1577975905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306362#discussion_r1578097126
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
> @@ -33,6 +35,8 @@ mkDerivationWith python3.pkgs.buildPythonApplication {
>  
>    buildInputs = [
>      gtk3
> +    qtwayland
> +    wayland

Not on darwin. We currently don't have a good way to represent this as qtwayland depends on `libdrm` (and we don't have recursive platform determining logic). Or `!stdenv.isDarwin`, whatever. This will very possibly be removed in future.
