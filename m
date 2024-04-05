From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare: 1.0.5900 -> 1.0.5918
Date: Fri, 05 Apr 2024 23:17:09 +0000
Message-ID: <301921.rc1554421282@nixpkgs.nixlore.dev>
In-Reply-To: <301921@nixpkgs.nixlore.dev>
References: <301921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301921#discussion_r1554421282
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3210,7 +3211,27 @@ let
> [...]
> +          substituteInPlace extension.js \
> +            --replace-fail '"xsel"' '"${xsel}/bin/xsel"'
> +        '';
> +
> +        meta = {
> +          description = "Real-time collaborative development for VS Code";
> +          homepage = "https://aka.ms/vsls-docs";
> +          changelog = "https://marketplace.visualstudio.com/items/MS-vsliveshare.vsliveshare/changelog";

Usually (or hopefully) alphabetical order is followed in attrs and lists. There are exceptions like: `meta.broken` which is always last to avoid git conflicts. `buildInputs` in Python won't follow alphabetical order too. But in general, if it is possible to follow alphabetical order it is a good way of organizing itens in attrs/lists.
Considering alphabetical order, `changelog` would be before `description`.
