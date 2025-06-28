From: "demoraescosta" <demoraescosta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yazi: yazi fails to extract .rar files. 7zip exits with code 2.
Date: Sat, 28 Jun 2025 23:53:23 +0000
Message-ID: <420866.c3016157924@nixpkgs.nixlore.dev>
In-Reply-To: <420866@nixpkgs.nixlore.dev>
References: <420866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420866#issuecomment-3016157924
X-GitHub-Login: demoraescosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a moment of divine inspiration I somehow managed to fix it on my first try, I added the following overlay to my home.nix file. 

```
nixpkgs.overlays = [
  (final: prev: {
    yazi = prev.yazi.override {
      _7zz = pkgs._7zz-rar;
    };
  })
];
```

Unsure if this is the best way to do this but it worked for me.
