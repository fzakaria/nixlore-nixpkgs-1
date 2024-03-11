From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] primecount, primesieve: refactor
Date: Mon, 11 Mar 2024 13:00:06 +0000
Message-ID: <294869.rc1519677448@nixpkgs.nixlore.dev>
In-Reply-To: <294869.patch.8bc529842155@nixpkgs.nixlore.dev>
References: <294869@nixpkgs.nixlore.dev> <294869.patch.8bc529842155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294869#discussion_r1519677448
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/primesieve/package.nix b/pkgs/by-name/pr/primesieve/package.nix
> @@ -1,25 +1,38 @@
> [...]
> +    rev = "v${finalAttrs.version}";
>      hash = "sha256-AHl2GfZ1oJ8ZyjJzvg10AqN7TA7HFZ+qa6N2v51Qa78=";
>    };
>  
> +  # Paranoia with some recent Darwin+CMake incidents on split output
> +  outputs = if stdenv.isDarwin
> +            then [ "out" ]
> +            else [ "out" "dev" "lib" "man" ];

```suggestion
  outputs = [ "out" "dev" "lib" "man" ];
```

I guess last time it failed because the darwin build generated a [bundle](https://en.wikipedia.org/wiki/Bundle_(macOS)), but that's not the general case. The output split works fine here.
