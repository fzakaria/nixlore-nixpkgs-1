From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webcord-vencord: Hang and segmentation fault on startup.
Date: Sun, 19 May 2024 07:07:28 +0000
Message-ID: <312208.c2119128941@nixpkgs.nixlore.dev>
In-Reply-To: <312208@nixpkgs.nixlore.dev>
References: <312208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312208#issuecomment-2119128941
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be caused by b21263b5044e1c5734fe7ca55e78afc08e24adcb and it's still broken on `master`. I was able to prevent the segfault by using electron 29:
```sh
nix run --impure --expr 'with import <nixpkgs> {}; webcord-vencord.override { webcord = webcord.override { electron = electron_29; }; }'
```
