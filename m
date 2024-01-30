From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Tue, 30 Jan 2024 17:14:02 +0000
Message-ID: <268559.rc1471642174@nixpkgs.nixlore.dev>
In-Reply-To: <268559.rc1470910071@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev> <268559.rc1470910071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#discussion_r1471642174
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tailor-gui/default.nix b/pkgs/os-specific/linux/tailor-gui/default.nix
> @@ -17,7 +17,7 @@ let
>    src = tuxedo-rs.src;
>    sourceRoot = "source/tailor_gui";
>    pname = "tailor_gui";
> -  version = tuxedo-rs.version;
> +  version = "0.2.3";

And if we use separate sources, tuxedo-rs could be updated and we'd forget to update tailor-gui, which would potentially break tailor-gui.
With shared sources, tailor-gui will fail to build if we update the source and the cargo hash changes.

This could potentially be solved with a `passthru.tests.version` for tailor-gui.
But as it stands, rust GTK apps don't support passing in a `--version` flag (afaik).
I've raised [an issue about this upstream](https://github.com/AaronErhardt/tuxedo-rs/issues/61). Maybe there's a way to do it.
