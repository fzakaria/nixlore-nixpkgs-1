From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Fri, 09 Aug 2024 21:08:32 +0000
Message-ID: <321026.rc1712206329@nixpkgs.nixlore.dev>
In-Reply-To: <321026.patch.fb911fa0a52b@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.patch.fb911fa0a52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1712206329
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +cePackages
> +// {
> +
> +  buildGraalvm = callPackage ./buildGraalvm.nix;
> +
> +  graalvm-ce = cePackages.graalvm-ce;
> +
> +  graalvm-oracle = callPackage ./graalvm-oracle { };

something like

```suggestion
  graalvm-oracle-22 = callPackage ./graalvm-oracle { version = "22"; };
  graalvm-oracle = graalvm-oracle-22;
```
