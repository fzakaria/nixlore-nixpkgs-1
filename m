From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmex: 1.6.3 -> 1.8.0
Date: Mon, 28 Oct 2024 23:48:04 +0000
Message-ID: <349736.rc1819902392@nixpkgs.nixlore.dev>
In-Reply-To: <349736.rc1819901272@nixpkgs.nixlore.dev>
References: <349736@nixpkgs.nixlore.dev> <349736.rc1819901272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349736#discussion_r1819902392
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/mmex/default.nix b/pkgs/applications/office/mmex/default.nix
> @@ -36,6 +47,8 @@ stdenv.mkDerivation rec {
>    '';
>  
>    nativeBuildInputs = [
> +    appstream # for appstreamcli
> +    appstream-glib

(You should set `strictDeps = true;` to ensure these are put into the proper places as that will make the build fail if you do it wrong.)
