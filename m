From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hiddify: init at 1.5.2
Date: Mon, 15 Jul 2024 06:54:41 +0000
Message-ID: <326367.rc1677381219@nixpkgs.nixlore.dev>
In-Reply-To: <326367.patch.fad51b4165d4@nixpkgs.nixlore.dev>
References: <326367@nixpkgs.nixlore.dev> <326367.patch.fad51b4165d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326367#discussion_r1677381219
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hiddify-next/package.nix b/pkgs/by-name/hi/hiddify-next/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +, buildGoModule
> +, libayatana-appindicator
> +}:
> +let
> +  pname = "hiddify-next";
> +  version = "1.5.2";
> +
> +  hiddify = fetchFromGitHub {

One may want to make these packages overridable. There are some solutions:

1. use `callPackage` to load from another file, as a default argument `{ ..., hiddify? callPackage ./hiddify.nix {}, ... }: flutter... { ... }`, and expose them in `passthru` of the main package
2. use `callPackages`, and write a set of packages, like https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/language-servers/nixd/default.nix
3. just split them into different by-name directories, and inherit `version` and `src`.
