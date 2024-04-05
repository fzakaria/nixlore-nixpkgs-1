From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare: 1.0.5900 -> 1.0.5918
Date: Fri, 05 Apr 2024 23:24:33 +0000
Message-ID: <301921.rc1554426021@nixpkgs.nixlore.dev>
In-Reply-To: <301921.rc1554421282@nixpkgs.nixlore.dev>
References: <301921@nixpkgs.nixlore.dev> <301921.rc1554421282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301921#discussion_r1554426021
X-GitHub-Login: deviant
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

This isn't true; attributes appear in a logical order in derivations. For instance, typically `pname` and then `version` can be found, then `src`, patches, and so on; and `meta` can be found at the end. Likewise, the meta has its own ordering: `changelog` appears after `homepage` and before `license`; this can be seen [in the Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-changelog).
