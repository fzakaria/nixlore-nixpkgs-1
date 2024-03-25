From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: init at 22+36
Date: Mon, 25 Mar 2024 13:31:30 +0000
Message-ID: <295440.rc1537605212@nixpkgs.nixlore.dev>
In-Reply-To: <295440.patch.d7c54882e62c@nixpkgs.nixlore.dev>
References: <295440@nixpkgs.nixlore.dev> <295440.patch.d7c54882e62c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295440#discussion_r1537605212
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17287,6 +17292,7 @@ with pkgs;
>    zulu11 = callPackage ../development/compilers/zulu/11.nix { };
>    zulu17 = callPackage ../development/compilers/zulu/17.nix { };
>    zulu21 = callPackage ../development/compilers/zulu/21.nix { };
> +  zulu22 = callPackage ../development/compilers/zulu/22.nix { };

```suggestion
```

I guess it's safe to drop the line, since only LTS versions of Zulu had Linux support in Nixpkgs and were exposed at the top level. You don't see a `dists.x86_64-linux` in `pkgs/development/compilers/zulu/18.nix`, for example.

If keeping `zulu22` is a necessity, please move these callPackages to `pkgs/top-level/java-packages.nix`.
