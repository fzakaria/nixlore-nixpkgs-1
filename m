From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: add fhs version
Date: Thu, 27 Mar 2025 15:43:29 +0000
Message-ID: <393260.rc2016977478@nixpkgs.nixlore.dev>
In-Reply-To: <393260.rc2016969002@nixpkgs.nixlore.dev>
References: <393260@nixpkgs.nixlore.dev> <393260.rc2016969002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393260#discussion_r2016977478
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -24,30 +25,47 @@ let
> [...]
> +  executableName = "copilot-language-server";
> +  fhs =
> +    { package }:
> +    buildFHSEnv {
> +      name = package.meta.mainProgram;
> +      version = package.version;
> +      targetPkgs = pkgs: [ pkgs.stdenv.cc.cc.lib ];
> +      runScript = "${package}/bin/${package.meta.mainProgram}";

Totally right, I tried to reinvent the wheel there 😂
