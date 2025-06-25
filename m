From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdqsort: init at unstable-2021-03-14
Date: Wed, 25 Jun 2025 11:30:52 +0000
Message-ID: <417794.rc2166489860@nixpkgs.nixlore.dev>
In-Reply-To: <417794.patch.c4f7b48d2c55@nixpkgs.nixlore.dev>
References: <417794@nixpkgs.nixlore.dev> <417794.patch.c4f7b48d2c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417794#discussion_r2166489860
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdqsort/package.nix b/pkgs/by-name/pd/pdqsort/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Novel sorting algorithm that combines the fast average case of randomized quicksort with the fast worst case of heapsort";
> +    homepage = "https://github.com/orlp/pdqsort";
> +    license = lib.licenses.zlib;
> +    maintainers = with lib.maintainers; [ jherland ];
> +    platforms = lib.platforms.x86_64;

```suggestion
    platforms = lib.platforms.any;
```

Is it the library or the passthru benchmark that's only `x86_64`?
Debian have it down as any arch https://packages.ubuntu.com/questing/pdqsort-dev and IDK where fedora specify but it's only the benchmark they limit to x86_64
https://src.fedoraproject.org/rpms/pdqsort/blob/rawhide/f/pdqsort.spec#_53
