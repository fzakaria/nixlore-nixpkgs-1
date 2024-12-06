From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yao-pkg: init at 6.1.1
Date: Fri, 06 Dec 2024 22:17:27 +0000
Message-ID: <362297.rc1874055769@nixpkgs.nixlore.dev>
In-Reply-To: <362297.patch.7115a5f5eba8@nixpkgs.nixlore.dev>
References: <362297@nixpkgs.nixlore.dev> <362297.patch.7115a5f5eba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362297#discussion_r1874055769
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yao-pkg/package.nix b/pkgs/by-name/ya/yao-pkg/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      This is also the most active and updated fork of the original vercel/pkg project.
> +      It packages your Node.js project into standalone executables, making it easy to
> +      distribute without requiring Node.js to be installed on the target system.
> +    '';
> +    mainProgram = "pkg";
> +    homepage = "https://github.com/yao-pkg/pkg";
> +    license = licenses.mit;
> +    platforms = platforms.all;

Definitely not the case - use all platforms supported by Node
```suggestion
    inherit (nodejs.meta) platforms;
```
