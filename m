From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbeaver-bin fails to start in master branch
Date: Sun, 18 Aug 2024 09:07:15 +0000
Message-ID: <330889.c2295187129@nixpkgs.nixlore.dev>
In-Reply-To: <330889@nixpkgs.nixlore.dev>
References: <330889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330889#issuecomment-2295187129
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry picked openjdk related commits onto the last known good commit before the staging merge (4d10225ee46c0ab16332a2450b493e0277d1741a) and I bisected it to a single commit that is causing the issue: dbd9745e11c6. If you want to quickly verify this is the failing commit (trying to build that exact commit will take a *long* time), I made a branch which has the good commit as the base and the bad commit cherry picked.

```sh
nix run github:nixos/nixpkgs/4d10225#dbeaver-bin # works
nix run github:gepbird/nixpkgs/dbeaver-bad-staging-commit#dbeaver-bin # fails
```

I don't have much time right now to look into what does the failing commit exactly do and how to fix this, anyone feel free to continue from here :)
