From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Fri, 19 Jan 2024 07:42:39 +0000
Message-ID: <281650.rc1458509310@nixpkgs.nixlore.dev>
In-Reply-To: <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1458509310
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    runHook prePatch
> +    patch -p1 < ${./main.patch}
> +    patch -p1 < ${./manage.patch}
> +    patch -p1 < ${./play.patch}
> +    patch -p1 < ${./types.patch}
> +    patch -p1 < ${./utils.patch}
> +    runHook postPatch
> +  '';

Simply listing the patches should be sufficient.

```suggestion
  patches = [
    ./main.patch
    ./manage.patch
    ./play.patch
    ./types.patch
    ./utils.patch
  ];
```

If the patches are only relevant for Nixpkgs then a comment that mention this would help in the future.
