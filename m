From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 19:02:30 +0000
Message-ID: <263375.rc1372204011@nixpkgs.nixlore.dev>
In-Reply-To: <263375.patch.628f13c025eb@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.patch.628f13c025eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372204011
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpu-energy-meter/package.nix b/pkgs/by-name/cp/cpu-energy-meter/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildInputs = [ libcap ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-fcommon";
> +
> +  postInstall = ''
> +    install -D --mode=444 --target-directory=$out/etc/udev/rules.d \
> +      $src/debian/additional_files/59-msr.rules

This could be shortened down if you don't want it taking 2 lines.

```suggestion
    install -Dm444 -t $out/etc/udev/rules.d $src/debian/additional_files/59-msr.rules
```
