From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets-unstable: 2024-12-02 -> 2025-03-12
Date: Tue, 18 Mar 2025 17:37:51 +0000
Message-ID: <390984.rc2001611580@nixpkgs.nixlore.dev>
In-Reply-To: <390984.patch.ee1e417d8846@nixpkgs.nixlore.dev>
References: <390984@nixpkgs.nixlore.dev> <390984.patch.ee1e417d8846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390984#discussion_r2001611580
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lap/default.nix b/pkgs/development/python-modules/lap/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with lib; {
> +    description = "Linear Assignment Problem solver (LAPJV/LAPMOD). ";
> +    homepage = "https://github.com/gatagat/lap";
> +    changelog = "https://github.com/gatagat/lap/releases/tag/v${version}";
> +    license = licenses.bsd2;
> +    maintainers = [ ];
> +  };
> +}

Someone has to maintain this package, add me, and yourself if you have the means for that. Also, note the `with lib;` reduction.

```suggestion
  meta = {
    description = "Linear Assignment Problem solver (LAPJV/LAPMOD). ";
    homepage = "https://github.com/gatagat/lap";
    changelog = "https://github.com/gatagat/lap/releases/tag/v${version}";
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers [ doronbehar tebriel ];
  };
}
```

I guessed your `lib.maintainers` attribute of course.
