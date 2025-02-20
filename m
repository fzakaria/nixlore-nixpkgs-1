From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: screenshare degradation
Date: Thu, 20 Feb 2025 17:36:33 +0000
Message-ID: <380429.c2672212315@nixpkgs.nixlore.dev>
In-Reply-To: <380429@nixpkgs.nixlore.dev>
References: <380429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380429#issuecomment-2672212315
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-posting #383706.
This should fix screen share and notifications.

Would appreciate if some of you could test the PR and report back.

Those that have a local nixpkgs checkout could do something like

```bash
git fetch origin refs/pull/383706/head
git checkout FETCH_HEAD
nix-build -A vesktop
./result/bin/vesktop
```

Those that don't:
```bash
# without flakes
NIX_PATH="nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/pull/383706/head.tar.gz" nix-build -A vesktop
./result/bin/vesktop

# with flakes
nix run --impure github:NixOS/nixpkgs/pull/383706/head#vesktop
```

Thanks :)
