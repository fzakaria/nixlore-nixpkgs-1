From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pict-rs_0_3: drop
Date: Wed, 21 Aug 2024 21:39:35 +0000
Message-ID: <336077.c2303057408@nixpkgs.nixlore.dev>
In-Reply-To: <336077@nixpkgs.nixlore.dev>
References: <336077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336077#issuecomment-2303057408
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, you can use this:

```nix
services.pict-rs.package = (import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/9b19f5e77dd906cb52dade0b7bd280339d2a1f3d.tar.gz";
    sha256 = "sha256:0939vbhln9d33xkqw63nsk908k03fxihj85zaf70i3il9z42q8mc";
  }) {}).pict-rs;
```

And ``PICTRS__SERVER__ADDRESS`` should indeed be used. It does bind correctly with ``systemd.services.pict-rs.environment.PICTRS__SERVER__ADDRESS = "127.0.0.1:5934";``
