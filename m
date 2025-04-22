From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linien-gui: fix build
Date: Tue, 22 Apr 2025 16:10:26 +0000
Message-ID: <400799.rc2054431511@nixpkgs.nixlore.dev>
In-Reply-To: <400799.rc2054170576@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev> <400799.rc2054170576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799#discussion_r2054431511
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linien-gui/package.nix b/pkgs/by-name/li/linien-gui/package.nix
> @@ -4,16 +4,44 @@
> [...]
>  
> -python3.pkgs.buildPythonApplication rec {
> +let
> +  loosenNumpy =
> +    p: pattern:
> +    p.overridePythonAttrs (old: {
> +      postPatch =
> +        (old.postPatch or "")

I just checked using `nix repl` and it woukd work without parentheses.
