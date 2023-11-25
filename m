From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages with meta.license as string are always considered as free
Date: Sat, 25 Nov 2023 14:48:54 +0000
Message-ID: <269788.c1826350301@nixpkgs.nixlore.dev>
In-Reply-To: <269788@nixpkgs.nixlore.dev>
References: <269788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269788#issuecomment-1826350301
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

License can be an attrset

For example this

```
license  = {
    fullName = "Oracle VM VirtualBox Extension Pack Personal Use and Evaluation License (PUEL)";
    url = "https://www.virtualbox.org/wiki/VirtualBox_PUEL";
    free = false;
};
```

is the same thing as
```
license = licenses.virtualbox-puel
```

https://github.com/NixOS/nixpkgs/blob/f2d3ee6d90350ed6fa9f8cc927decad45c6bab33/lib/licenses.nix#L1137-L1140
