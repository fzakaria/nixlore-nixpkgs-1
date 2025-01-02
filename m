From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `nixos-render-docs`: Support explicit anchors in markdown for optional compatibility with the HTML renderer
Date: Thu, 02 Jan 2025 21:25:21 +0000
Message-ID: <370352.rc1901274207@nixpkgs.nixlore.dev>
In-Reply-To: <370352.rc1901257612@nixpkgs.nixlore.dev>
References: <370352@nixpkgs.nixlore.dev> <370352.rc1901257612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370352#discussion_r1901274207
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -193,12 +193,16 @@ rec {
>    optionsCommonMark =
>      pkgs.runCommand "options.md"
>        {
> +        __structuredAttrs = true;
>          nativeBuildInputs = [ pkgs.nixos-render-docs ];
> +        # For overriding
> +        extraArgs = [ ];

`optionsCommonMark` has no in-tree usage at this time.

I will use it in https://github.com/hercules-ci/flake.parts-website, which currently relies on a rather outdated branch to provide this functionality.

Arguably this should be used in a test, but as of yet, we don't have that.
