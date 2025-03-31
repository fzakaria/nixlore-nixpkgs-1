From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Mon, 31 Mar 2025 10:43:23 +0000
Message-ID: <394838.rc2020810058@nixpkgs.nixlore.dev>
In-Reply-To: <394838@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#discussion_r2020810058
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
> @@ -1,15 +1,15 @@
> [...]
>    gitMinimal,
>    portaudio,
>    playwright-driver,
>  }:
>  
>  let
> -  python3 = python312.override {
> +  python3 = python.override {

The module for aider-chat is incorrect, but the application needs 3.12 to work. I know i need to fix this, but for a proper fix, the python version needs to be set in the package.nix 
Aider doesnt work with 3.13 yet
