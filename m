From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: 0.7.3 -> 0.8.2
Date: Mon, 17 Mar 2025 15:48:45 +0000
Message-ID: <388999.c2730021263@nixpkgs.nixlore.dev>
In-Reply-To: <388999@nixpkgs.nixlore.dev>
References: <388999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388999#issuecomment-2730021263
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.8.2 is released, so I've un-drafted.

Incidentally, the update script was failing with a non-zero exit code. IDK if that's related to  #388989 or just because `fetch-deps` was a no-op when bumping from 0.8.0 to 0.8.2.

```sh
nix-shell maintainers/scripts/update.nix --argstr package nexusmods-app
```

I didn't look into it in too much detail, the update script _was_ able to bump the version & hash before exiting and I was able to manually build/run `fetch-deps`.

EDIT: in hindsight I was probably running into https://github.com/NixOS/nixpkgs/issues/389194.
EDIT2: yes, after rebasing the update script works fine
