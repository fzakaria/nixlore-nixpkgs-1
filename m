From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: allow specifying the lib argument to nixosSystem
Date: Sat, 30 Dec 2023 10:10:01 +0000
Message-ID: <273942.rc1438542438@nixpkgs.nixlore.dev>
In-Reply-To: <273942.patch.47d6b21930a6@nixpkgs.nixlore.dev>
References: <273942@nixpkgs.nixlore.dev> <273942.patch.47d6b21930a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273942#discussion_r1438542438
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -21,16 +21,35 @@
> [...]
> +            } // args
>            );
>        });
>  
> -      checks.x86_64-linux.tarball = jobs.tarball;
> +      checks.x86_64-linux = {
> +        tarball = jobs.tarball;
> +        # Test that ensures that the nixosSystem function can accept a lib argument

This is a prominent location, so let's inform those who learn by example.
```suggestion
        # Test that ensures that the nixosSystem function can accept a lib argument
        # Note: prefer not to extend or modify `lib`, especially if you want to share reusable modules
        #       alternatives include: `import` a file, or put a custom library in an option or in `_module.args.<libname>`
```
