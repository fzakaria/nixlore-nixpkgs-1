From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: build pyzfs Python module
Date: Thu, 30 Apr 2026 15:13:43 +0000
Message-ID: <293135.rc3168948290@nixpkgs.nixlore.dev>
In-Reply-To: <293135.patch.43744e760fe9@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev> <293135.patch.43744e760fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135#discussion_r3168948290
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8949,6 +8949,12 @@ self: super: with self; {
>        }
>      )).py;
>  
> +  libzfs_core = toPythonModule (
> +    pkgs.zfs.override {
> +      enablePython = true;
> +    }
> +  );

```suggestion
  libzfs_core_2_3 = toPythonModule (
    pkgs.zfs_2_3.override {
      enablePython = true;
      python3Packages = self;
    }
  );
```

I'm not sure about this package name, but something to enable the matrix seems important. Upstream doesn't appear to actually publish this package in pypi...
