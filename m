From: "camilosampedro" <camilosampedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sun, 18 Feb 2024 00:31:25 +0000
Message-ID: <287923.c1950635905@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-1950635905
X-GitHub-Login: camilosampedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this in `deluge`:

https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/torrent/deluge.nix

When you use `declarative = true`, it tries to use the options that are required to be declarative, and if they are not set it errors:

```
The option `services.deluge.authFile' is used but not defined.
```

But it doesn't happen the other way, if `authFile` is declared and `declarative = false`
