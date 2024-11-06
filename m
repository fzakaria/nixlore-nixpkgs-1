From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: 1.9.0 -> 1.9.1, build from source
Date: Wed, 06 Nov 2024 12:38:13 +0000
Message-ID: <352329.rc1830951603@nixpkgs.nixlore.dev>
In-Reply-To: <352329.patch.973542f89a32@nixpkgs.nixlore.dev>
References: <352329@nixpkgs.nixlore.dev> <352329.patch.973542f89a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352329#discussion_r1830951603
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
> @@ -1,59 +1,63 @@
> [...]
> -    ./jailer --version
> -  '';
> +  cargoBuildFlags = [
> +    "--workspace"
> +  ];
> +
> +  checkFlags = [
> +    "--skip test_read_valid_sysfs_file"     # requires /sys/devices/virtual/dmi

```suggestion
    "--skip=test_read_valid_sysfs_file"     # requires /sys/devices/virtual/dmi
```

Also for below
