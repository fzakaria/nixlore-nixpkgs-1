From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elm: refactor file structure
Date: Thu, 28 Mar 2024 15:39:59 +0000
Message-ID: <299780.rc1543190239@nixpkgs.nixlore.dev>
In-Reply-To: <299780.patch.d05f19f5c298@nixpkgs.nixlore.dev>
References: <299780@nixpkgs.nixlore.dev> <299780.patch.d05f19f5c298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299780#discussion_r1543190239
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/lib/makeDotElm.nix b/pkgs/development/compilers/elm/lib/makeDotElm.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +          configurePhase = ''
> +            true
> +          '';
> +
> +          buildPhase = ''
> +            true
> +          '';

since you're already touching these files - I would change this to use

    dontConfigure = true;
    dontBuild = true;
    
 instead and remove the 2 noOped phases.
