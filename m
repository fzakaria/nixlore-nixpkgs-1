From: "int0h" <int0h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arduino-ide: arduino-ide crashes with segfault/libxkbfile
Date: Sun, 18 May 2025 12:41:55 +0000
Message-ID: <407966.c2888968812@nixpkgs.nixlore.dev>
In-Reply-To: <407966@nixpkgs.nixlore.dev>
References: <407966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407966#issuecomment-2888968812
X-GitHub-Login: int0h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up adding python dependency as well (as in my case it was required for development):
```
extraPkgs = pkgs: [ 
    pkgs.libsecret
    pkgs.xorg.libxkbfile
    pkgs.python314
  ];
```

I'm not sure how it should be handled properly in Nixos, but I wish adding `pkgs.arduino-ide` was enough to run and work with that. So you can still consider these `extraPkgs`. 

But it does not crash on unstable branch, so I'll close the issue.
