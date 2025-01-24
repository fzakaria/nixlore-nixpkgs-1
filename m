From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wike: fix gnome shell search integration
Date: Fri, 24 Jan 2025 19:16:29 +0000
Message-ID: <376292.rc1929132073@nixpkgs.nixlore.dev>
In-Reply-To: <376292.rc1929034853@nixpkgs.nixlore.dev>
References: <376292@nixpkgs.nixlore.dev> <376292.rc1929034853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376292#discussion_r1929132073
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wike/package.nix b/pkgs/by-name/wi/wike/package.nix
> @@ -50,9 +50,13 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -    pygobject3
> +  propagatedBuildInputs = [
> +    (python3.withPackages (
> +      pkgs: with pkgs; [
> +        pygobject3
> +        requests
> +      ]
> +    ))

Huh, weird. But if it works it works 😆
