From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: 0.6.1 -> 0.7.0
Date: Sun, 04 Feb 2024 19:48:20 +0000
Message-ID: <286187.rc1477428464@nixpkgs.nixlore.dev>
In-Reply-To: <286187.patch.340654adda3f@nixpkgs.nixlore.dev>
References: <286187@nixpkgs.nixlore.dev> <286187.patch.340654adda3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286187#discussion_r1477428464
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rustic-rs/default.nix b/pkgs/tools/backup/rustic-rs/default.nix
> @@ -10,16 +10,16 @@
> [...]
>      repo = "rustic";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-rpIEgQYwfManfgTrhCt6/Q4VBY2yyn4edC6/mz5D7nM=";
> +    hash = "sha256-jUAmboJTzX4oJZy9rFiPRbm94bVpZGa0SaqotoCU/Ss=";
>    };
>  
> -  cargoHash = "sha256-q+K887jPB9i9iXpFYXjn3zppAPWNlTc2AG7ivOr77J4=";
> +  cargoHash = "sha256-iZuWlYDGGziwb49BfKdt9Ahs6oQ0Ij2iiT0tvL7ZIVk=";

```suggestion
  cargoHash = "sha256-iZuWlYDGGziwb49BfKdt9Ahs6oQ0Ij2iiT0tvL7ZIVk=";
  
  # At the time of writing, upstream defaults to "self-update" and "webdav".
  # "self-update" is a self-updater, which we don't want in nixpkgs.
  buildNoDefaultFeatures = true;
  buildFeatures = [
    "webdav"
  ];
```

Before:
```
❯ result/bin/rustic self-update
rustic version 0.7.0 is up-to-date!
```

After:
```
❯ result/bin/rustic self-update
error: This version of rustic was built without the "self-update" feature. Please use your system package manager to update it.
```
