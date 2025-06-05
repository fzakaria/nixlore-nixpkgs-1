From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinysparql: remove systemd and dbus dependencies
Date: Thu, 05 Jun 2025 13:19:44 +0000
Message-ID: <412935.rc2128841654@nixpkgs.nixlore.dev>
In-Reply-To: <412935.patch.e82b31a001a6@nixpkgs.nixlore.dev>
References: <412935@nixpkgs.nixlore.dev> <412935.patch.e82b31a001a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412935#discussion_r2128841654
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
> @@ -100,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
>    mesonFlags =
>      [
>        "-Ddocs=true"
> +      "-Dsystemd_user_services_dir=${placeholder "out"}/share/systemd/user"

So I've just noticed that that with this change, we lose a symlink from $out/lib/systemd/user to $out/share/systemd/user.  Does that matter?  If it does, changing this to use lib means we get outputs identical to how they were before this change.
