From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: set `preferLocalBuild = true`
Date: Wed, 19 Nov 2025 09:24:55 +0000
Message-ID: <366991.c3551688137@nixpkgs.nixlore.dev>
In-Reply-To: <366991@nixpkgs.nixlore.dev>
References: <366991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366991#issuecomment-3551688137
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to chime in here, but building from a github workflow runner now fails and I'm suspecting this is the cause. It's weird that building from my local machine works fine and not in a CI runner. Here's the error output:
```
error: Cannot build '/nix/store/3xza416kc3hkb7ygyhxc24vxwlm2fdrq-man-cache.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ja6dgikyr1ngnkbc8w4p3m38x2r7sidy-man-cache
error: Cannot build '/nix/store/dk40akj2rxfd3c9a5avhn2a1a37s584l-etc-man_db.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r2i0xdvirgipjm8zcmp78amax339z2dg-etc-man_db.conf
error: Cannot build '/nix/store/ihyl5yg849d23y2kydmm4njbkkc8l6zx-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qdlq1m9qixykkd9wsvcf7l173qdp8ind-etc
building '/nix/store/738yqbnakx3ddjmzjh6i70yzpm04vi99-system-path.drv'...
error: Cannot build '/nix/store/p35cjcrfdv6gi3fhdz1n6aqw1iiv9sfi-nixos-system-budimanjojo-main-25.05.20251116.4c8cdd5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/98fnqv841b03kdc2c05cq9yg13iq6ccs-nixos-system-budimanjojo-main-25.05.20251116.4c8cdd5
```

Here's a link to the workflow (don't know how long does github keep the log): https://github.com/budimanjojo/nix-config/actions/runs/19494791493/job/55795367661
