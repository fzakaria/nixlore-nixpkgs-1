From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-sequoia: init at 1.7.0
Date: Sun, 10 Nov 2024 15:33:48 +0000
Message-ID: <354645.rc1835723106@nixpkgs.nixlore.dev>
In-Reply-To: <354645.patch.a2d3ae028622@nixpkgs.nixlore.dev>
References: <354645@nixpkgs.nixlore.dev> <354645.patch.a2d3ae028622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354645#discussion_r1835723106
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpm-sequoia/package.nix b/pkgs/by-name/rp/rpm-sequoia/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  # Ensure the generated .pc file gets the correct prefix
> +  env.PREFIX = placeholder "out";
> +
> +  preInstall =
> +    # Install the generated pc file for consumption by the dependents
> +    ''
> +      install -d $dev/lib/pkgconfig
> +      install -Dm644 target/release/rpm-sequoia.pc $dev/lib/pkgconfig

```suggestion
      install -Dm644 target/release/rpm-sequoia.pc -t $dev/lib/pkgconfig
```
