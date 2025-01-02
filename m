From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `nixos-render-docs`: Support explicit anchors in markdown for optional compatibility with the HTML renderer
Date: Thu, 02 Jan 2025 21:02:05 +0000
Message-ID: <370352.rc1901257612@nixpkgs.nixlore.dev>
In-Reply-To: <370352.patch.e2078ef31e1a@nixpkgs.nixlore.dev>
References: <370352@nixpkgs.nixlore.dev> <370352.patch.e2078ef31e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370352#discussion_r1901257612
X-GitHub-Login: MattSturgeon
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

I don't see this overridden anywhere in this PR, is the intention to do so in a follow-up?
