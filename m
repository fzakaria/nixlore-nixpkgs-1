From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wike: fix gnome shell search integration
Date: Fri, 24 Jan 2025 17:41:44 +0000
Message-ID: <376292.rc1929034853@nixpkgs.nixlore.dev>
In-Reply-To: <376292.patch.e77816dadf15@nixpkgs.nixlore.dev>
References: <376292@nixpkgs.nixlore.dev> <376292.patch.e77816dadf15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376292#discussion_r1929034853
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

I don't believe this change is required, as `buildPythonApplication` and `wrapPythonProgramsIn` *should* be handling the Python packages here just fine. Were you running into issues with it?
