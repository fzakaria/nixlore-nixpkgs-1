From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alire: 1.2.2 -> 2.0.0
Date: Mon, 18 Mar 2024 16:30:02 +0000
Message-ID: <296725.rc1528883283@nixpkgs.nixlore.dev>
In-Reply-To: <296725.patch.e504a5da339a@nixpkgs.nixlore.dev>
References: <296725@nixpkgs.nixlore.dev> <296725.patch.e504a5da339a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296725#discussion_r1528883283
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/alire/default.nix b/pkgs/development/tools/build-managers/alire/default.nix
> @@ -7,25 +7,27 @@
> [...]
>      fetchSubmodules = true;
>    };
>  
>    nativeBuildInputs = [ gprbuild gnat ];
>  
> -  # on HEAD (roughly 2c4e5a3), alire provides a dev/build.sh script. for now,
> -  # just use gprbuild.
> +  patches = [ ./control-job-count.patch ];

fetchpatch is preferred https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches

```suggestion
  patches = [
    (fetchpatch {
      name = "control-build-jobs.patch";
      url = "https://github.com/alire-project/alire/commit/2b663e87bdc3d4ba808149bad97bac5c60889b6b.patch";
      hash = "the hash";
    })
  ];
```
