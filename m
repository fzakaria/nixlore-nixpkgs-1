From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: add fhs version
Date: Thu, 03 Apr 2025 09:11:03 +0000
Message-ID: <393260.rc2026548971@nixpkgs.nixlore.dev>
In-Reply-To: <393260.rc2026539998@nixpkgs.nixlore.dev>
References: <393260@nixpkgs.nixlore.dev> <393260.rc2026539998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393260#discussion_r2026548971
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -24,8 +25,23 @@ let
> [...]
> +      version = package.version;
> +      targetPkgs = pkgs: [ pkgs.stdenv.cc.cc.lib ];
> +      runScript = lib.getExe package;
> +
> +      meta = package.meta // {
> +        description =
> +          package.meta.description
> +          + " (FHS-wrapped). Use this version if you have trouble with the normal one.";

Could I reference the issue #391730 in the text? And if so, as link or just the issue number?
