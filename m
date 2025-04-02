From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Wed, 02 Apr 2025 12:36:42 +0000
Message-ID: <392804.c2772427993@nixpkgs.nixlore.dev>
In-Reply-To: <392804@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#issuecomment-2772427993
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you'll need to open a new PR.

You can reset to before your merge commit using:

```sh
git reset --hard 9aca32c220687b27aec4f3ed3d5707357adaede5
```

After that, you can run the auto-rebase script which should format the files.

```sh
git fetch upstream

./maintainers/scripts/auto-rebase/run.sh upstream/master
```

(After rebasing you may also need to re-format, I'm unsure)

After that, you can force-push:

```sh
git push --force-with-lease
```
