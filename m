From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lutris: fix Dolphin and RPCS3 AppImage; add rapiteanu to maintainer list
Date: Wed, 04 Dec 2024 13:31:45 +0000
Message-ID: <350535.c2517396142@nixpkgs.nixlore.dev>
In-Reply-To: <350535@nixpkgs.nixlore.dev>
References: <350535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350535#issuecomment-2517396142
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to do the reformatting as the first commit in the branch? Then it would be trivial to verify that it doesn't change anything semantically:

```bash
git checkout abf020202da33a521db55e1f341a17af29d26d38 # upstream master
nix-build -A lutris
git cherry-pick [reformatting commit]
nix-build -A lutris # and verify that it just spits out the same result path
```
