From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Tue, 30 Jan 2024 10:30:51 +0000
Message-ID: <268559.rc1470972150@nixpkgs.nixlore.dev>
In-Reply-To: <268559.rc1470910071@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev> <268559.rc1470910071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#discussion_r1470972150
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

Do you see any actual pitfalls to this?

A single source can have more than one package.

The crates in tuxedo-rs have versions that update independently, but the packages still belong together, and ideally the sources shouldn't be out of sync.

I would read the versions from the respective Cargo.toml, but that would be IFD...
