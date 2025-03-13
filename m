From: "TheStachelfisch" <TheStachelfisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] moonraker (and friends): update, wire up klipper-estimator analysis support
Date: Thu, 13 Mar 2025 18:06:02 +0000
Message-ID: <382068.c2722284311@nixpkgs.nixlore.dev>
In-Reply-To: <382068@nixpkgs.nixlore.dev>
References: <382068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382068#issuecomment-2722284311
X-GitHub-Login: TheStachelfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That sounds wrong. Is your /var partition mounted noexec or something?

My / partition is not mounted with any particular options. 
Checking `/var/lib/moonraker/tools/klipper_estimator` the directory contains no items and the owner is root. All other items in the moonraker directory are owned by the moonraker user and group. Only the tools directory is owned by root.

```
thestachelfisch@printy:/var/lib/moonraker/tools/ > sudo ls -la
total 12
drwxr-xr-x  3 root      root      4096 13. Mär 19:00 .
drwxr-xr-x 10 moonraker moonraker 4096  4. Mär 21:30 ..
drwxr-xr-x  2 root      root      4096 13. Mär 19:00 klipper_estimator
thestachelfisch@printy:/var/lib/moonraker/tools/ > sudo ls -la klipper_estimator
total 8
drwxr-xr-x 2 root root 4096 13. Mär 19:00 .
drwxr-xr-x 3 root root 4096 13. Mär 19:00 ..
thestachelfisch@printy:/var/lib/moonraker/tools/ >  
```

This is after deleting the klipper_estimator directory manually and running nixos-rebuild again.
