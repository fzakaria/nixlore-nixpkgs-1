From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.14.1 -> 0.15.0; added feature checks
Date: Tue, 30 Apr 2024 03:36:04 +0000
Message-ID: <307726.rc1584088448@nixpkgs.nixlore.dev>
In-Reply-To: <307726.rc1584074875@nixpkgs.nixlore.dev>
References: <307726@nixpkgs.nixlore.dev> <307726.rc1584074875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307726#discussion_r1584088448
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
> @@ -17,20 +17,26 @@
>  , rustPlatform
>  , lib
>  , fetchFromGitHub
> +, luajit
> +, luajitPackages
> +, libpulseaudio
> +, features ? []

Unless you are wanting to be able to use `features` the same way cargo uses them when defining dependencies in Cargo.toml, however I'm not 100% on how to do that with `rustPlatform` although could probably investigate. 

This is based off of what was provided by upstreams `default.nix`
