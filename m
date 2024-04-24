From: "pierzchalski" <pierzchalski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libarchive
Date: Wed, 24 Apr 2024 11:47:16 +0000
Message-ID: <300512.c2074757055@nixpkgs.nixlore.dev>
In-Reply-To: <300512@nixpkgs.nixlore.dev>
References: <300512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300512#issuecomment-2074757055
X-GitHub-Login: pierzchalski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case anyone else is running into this: I worked around the issue by changing my build directory to somewhere which actually had a `tmpfs`:

```
# in ~/.config/nix/nix.conf:
build-dir = /dev/shm
```

(Turns out the `/tmp` directory on the machine in question is using `xfs` 🤷 )
