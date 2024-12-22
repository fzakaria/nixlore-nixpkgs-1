From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libportal: 0.8.1 -> 0.9.0
Date: Sun, 22 Dec 2024 13:13:23 +0000
Message-ID: <367292.rc1894928296@nixpkgs.nixlore.dev>
In-Reply-To: <367292.patch.3b4fa9a158f2@nixpkgs.nixlore.dev>
References: <367292@nixpkgs.nixlore.dev> <367292.patch.3b4fa9a158f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367292#discussion_r1894928296
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libportal/package.nix b/pkgs/by-name/li/libportal/package.nix
> @@ -74,9 +74,9 @@ stdenv.mkDerivation rec {
>      (lib.mesonEnable "backend-gtk4" (variant == "gtk4"))
>      (lib.mesonEnable "backend-qt5" (variant == "qt5"))
>      (lib.mesonEnable "backend-qt6" (variant == "qt6"))
> -    (lib.mesonBool "vapi" (variant != "qt5"))
> -    (lib.mesonBool "introspection" (variant != "qt5"))
> -    (lib.mesonBool "docs" (variant != "qt5")) # requires introspection=true
> +    (lib.mesonBool "vapi" (variant != "qt5" && variant != "qt6"))

Perhaps this should be a separate commit with an explanation in the commit message?
