From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wike: fix gnome shell search integration
Date: Fri, 24 Jan 2025 17:53:07 +0000
Message-ID: <376292.rc1929046827@nixpkgs.nixlore.dev>
In-Reply-To: <376292.rc1929034853@nixpkgs.nixlore.dev>
References: <376292@nixpkgs.nixlore.dev> <376292.rc1929034853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376292#discussion_r1929046827
X-GitHub-Login: ghost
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

yep, without doing that I get the "ModuleNotFound" error for "gi". On the Matrix room, someone mentioned that they needed to use python3.withPackages in order for stuff to work, and when I did this, I could proceed with another issue which was solved with wrapGapp, now wrapPythonProgramsIn.
