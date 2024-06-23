From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Remove --preserve-env in sudo
Date: Sun, 23 Jun 2024 08:29:48 +0000
Message-ID: <321771.c2184892498@nixpkgs.nixlore.dev>
In-Reply-To: <321771@nixpkgs.nixlore.dev>
References: <321771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321771#issuecomment-2184892498
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to break the `nextcloud-occ` when being run as nextcloud user

```log
[nextcloud@tank:~]$ nextcloud-occ
/run/current-system/sw/bin/nextcloud-occ: line 8: /nix/store/266vrngrbyyc2hnn8j7lak2y4nm70sa2-nextcloud-29.0.2-with-apps/NEXTCLOUD_CONFIG_DIR=/persist/var/lib/nextcloud/config: No such file or directory

[nextcloud@tank:~]$
```

It also broke on system activation after cherry-picking the PR into my nixpkgs fork.

I try to take a deeper look later when I am at a desktop machine
