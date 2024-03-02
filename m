From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: switch elfutils in for abandoned libelf
Date: Sat, 02 Mar 2024 21:18:03 +0000
Message-ID: <290034.rc1510078441@nixpkgs.nixlore.dev>
In-Reply-To: <290034.rc1499578289@nixpkgs.nixlore.dev>
References: <290034@nixpkgs.nixlore.dev> <290034.rc1499578289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290034#discussion_r1510078441
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -151,6 +151,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dgtk_doc=${lib.boolToString buildDocs}"
>      "-Dnls=enabled"
>      "-Ddevbindir=${placeholder "dev"}/bin"
> +  ] ++ lib.optionals (!stdenv.isLinux) [
> +    "-Dlibelf=disabled"

The feature allows dumping gresources embedded into ELF files (e.g. `gresource list result/lib/libgtk-3.so.0`). Not sure how important that is on Darwin when they use Mach-O instead, probably only if someone is debugging Linux programs on Mac.
