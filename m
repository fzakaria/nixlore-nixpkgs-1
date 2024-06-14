From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrcget: init at 0.4.0
Date: Fri, 14 Jun 2024 08:58:43 +0000
Message-ID: <318068.rc1639509145@nixpkgs.nixlore.dev>
In-Reply-To: <318068.patch.7e0499d43b69@nixpkgs.nixlore.dev>
References: <318068@nixpkgs.nixlore.dev> <318068.patch.7e0499d43b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318068#discussion_r1639509145
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +    npmDepsHash = "sha256-qQ5UMO3UuD6IvUveTRF35qTlGq5PMbxp1Q4UroDqVtk=";
> +
> +    # packageJSON = ./package.json;
> +    postBuild = ''
> +      cp -r dist/ $out
> +    '';
> +  };

I think you could add this as its own attribute to the package.

i.e.

```nix
rustPlatform.buildRustPackage rec {
  inherit version src pname;

  frontend = buildNpmPackage {
		...
  };
  ...
}
```
This would also allow you to reference the output of this in `postBuild` using `$frontend`. The main reason for doing this would be to allow overriding this in case someone needs to for whatever reason, as well as allowing users to build the frontend (and test the package more easily)
