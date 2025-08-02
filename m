From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.desktop_notifications: init at 0.106.1
Date: Sat, 02 Aug 2025 23:04:34 +0000
Message-ID: <419914.rc2249452955@nixpkgs.nixlore.dev>
In-Reply-To: <419914.rc2249411275@nixpkgs.nixlore.dev>
References: <419914@nixpkgs.nixlore.dev> <419914.rc2249411275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419914#discussion_r2249452955
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -58,6 +58,7 @@ lib.makeScope newScope (
>          skim = callPackage ./skim.nix { };
>          semver = callPackage ./semver.nix { };
>          hcl = callPackage ./hcl.nix { };
> +        desktop_notifications = callPackage ./desktop-notifications.nix { };

Nothing specific to nushell plugins AFAICT.

Relevant (general) [package naming conventions](https://github.com/NixOS/nixpkgs/blob/42c1366a75ce5321f20549f51c0fcecc4f854edf/pkgs/README.md) snippets:
> New attribute names should be the same as the value in pname.

> Hyphenated names should not be converted to [snake case](https://en.wikipedia.org/wiki/Snake_case) or [camel case](https://en.wikipedia.org/wiki/Camel_case). This was done historically, but is not necessary any more. [The Nix language allows dashes in identifiers since 2012](https://github.com/NixOS/nix/commit/95c74eae269b2b9e4bc514581b5caa1d80b54acc).

> It should be identical to the upstream package name.

Given that the upstream name is `nu_plugin_desktop_notifications` I think the attrname `nushellPlugins.desktop_notifications` makes most sense, as `pname` also already reflects the upstream name with underscores too.

The file name should then probably also use underscores.
