From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mydumper: 0.18.1-1 -> 0.19.1-3
Date: Tue, 29 Apr 2025 17:03:18 +0000
Message-ID: <400153.c2839607236@nixpkgs.nixlore.dev>
In-Reply-To: <400153@nixpkgs.nixlore.dev>
References: <400153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400153#issuecomment-2839607236
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @davidducos.
The `gzip` and `zstd` utilities can usually be found at the `/run/current-system/sw/bin` path:
```
/run/current-system/sw/bin/gzip
/run/current-system/sw/bin/zstd
```

But this may not always be the case, for example on a system with minimal services, etc.
Therefore, when building packages, we try to specify the full path to the utility. Example:
```
/nix/store/0d3d2c8rk0qn1q9frxfsgzw6yp4cddph-gzip-1.13/bin/gzip
/nix/store/pxj1lzckc1sa5zmgckb6sm9b2v30qh57-zstd-1.5.7-bin/bin/zstd
```

Right now we could settle on this variant:
```
    substituteInPlace src/common.c\
      --replace-fail '"/usr/bin/gzip", "/bin/gzip"' '"${gzip}/bin/gzip"'\
      --replace-fail '"/usr/bin/zstd", "/bin/zstd"' '"${zstd}/bin/zstd"'
```
But to do that, you have to allow names with long paths (Example in my previous post).
