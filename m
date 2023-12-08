From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing python311Packages.libtorrent-rasterbar doesn't bring libtorrent into scope
Date: Fri, 08 Dec 2023 15:09:00 +0000
Message-ID: <272866.c1847344791@nixpkgs.nixlore.dev>
In-Reply-To: <272866@nixpkgs.nixlore.dev>
References: <272866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272866#issuecomment-1847344791
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try making your Python able to see the package:

```bash
nix-shell -p '(python3.withPackages(ps: with ps; [ libtorrent-rasterbar ]))' --run "python -c \"import libtorrent;\""
```

See more [here](https://nixos.wiki/wiki/Python).
