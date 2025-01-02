From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `nixosOptionsDoc.optionsMarkdown`: init, with anchors
Date: Thu, 02 Jan 2025 20:10:27 +0000
Message-ID: <300309.rc1901223572@nixpkgs.nixlore.dev>
In-Reply-To: <300309.rc1546776990@nixpkgs.nixlore.dev>
References: <300309@nixpkgs.nixlore.dev> <300309.rc1546776990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300309#discussion_r1901223572
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -106,6 +108,21 @@ in rec {
> [...]
> +      --manpage-urls ${pkgs.path + "/doc/manpage-urls.json"} \
> +      --revision ${lib.escapeShellArg revision}${
> +        lib.optionalString markdownAnchors '' \
> +          --render-anchors \
> +          --anchor-prefix ${lib.escapeShellArg optionIdPrefix}''} \
> +      ${optionsJSON}/share/doc/nixos/options.json \
> +      $out
> +  '';

In https://github.com/NixOS/nixpkgs/pull/370352 I avoid this duplication by introducing `extraArgs` which can be overridden. That's much simpler and doesn't cause duplication.
