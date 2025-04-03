From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: add fhs version
Date: Thu, 03 Apr 2025 12:43:56 +0000
Message-ID: <393260.rc2026919618@nixpkgs.nixlore.dev>
In-Reply-To: <393260.rc2026539998@nixpkgs.nixlore.dev>
References: <393260@nixpkgs.nixlore.dev> <393260.rc2026539998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393260#discussion_r2026919618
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

I added a disclaimer to open the package details for more information on when to use it, and added the error messages into `longDescription`. I wasn't sure if `description` supports markdown and it should be kept short, so I opted for the `longDescription` (hence the multiple force-pushes... check trice and push once 😂... still learning tho!).
