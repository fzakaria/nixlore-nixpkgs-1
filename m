From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: debugpy halts any build at the check phase
Date: Thu, 18 Jan 2024 16:05:04 +0000
Message-ID: <262000.c1898772159@nixpkgs.nixlore.dev>
In-Reply-To: <262000@nixpkgs.nixlore.dev>
References: <262000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262000#issuecomment-1898772159
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build it by disabling the pytest check:
```
pkgs.python310.debugpy.overrideAttrs (self: super: {
    pytestCheckPhase = ''true'';
});
```
but I don't know how to overlay this in other packages (I don't really understand that aspect of Nix).
