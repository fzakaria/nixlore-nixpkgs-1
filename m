From: "MBanucu" <MBanucu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp - pdf annotation tool can't export pdf (cairo error)
Date: Mon, 10 Feb 2025 20:46:31 +0000
Message-ID: <365575.c2649198854@nixpkgs.nixlore.dev>
In-Reply-To: <365575@nixpkgs.nixlore.dev>
References: <365575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365575#issuecomment-2649198854
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a temporary workaround, you can use the xournalpp from 24.05. I can confirm it can export a PDF that the latest version can't: `nix shell -f channel:nixos-24.05 xournalpp`.

For me the command line for the workaround is:
```
nix-shell -I nixpkgs=channel:nixos-24.05 -p xournalpp
```
Apparently this is using another version of Cairo or something so it works. This is also using Xournal++ version 1.2.3 instead of version 1.2.4.

To make the change permanent you can use these lines in `/etc/nixos/configuration.nix`:
```
  nixpkgs.overlays = [
    (self: super: {
      # Override xournalpp with the version from the 24.05 release
      xournalpp = (import (builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/24.05.tar.gz";
      }) {}).xournalpp;
    })
  ];
```

Building Xournal++ version 1.2.3 from source like this does not make the pdf export work:
```
  nixpkgs.overlays = [
    (self: super: {
      xournalpp = super.xournalpp.overrideAttrs (oldAttrs: {
        src = super.fetchFromGitHub {
          owner = "xournalpp";
          repo = "xournalpp";
          rev = "v1.2.3"; # Using the tag (recommended)
          sha256 = "1rj9kz21r59cswfpczp5dcmvchbbmybv661iyycaiii2z5gh0h7i"; # The SHA256 hash you just obtained
        };
      });
    })
  ];
```
The SHA256 was obtained like this:
```
nix-prefetch-url --unpack --type sha256 https://github.com/xournalpp/xournalpp/archive/refs/tags/v1.2.3.tar.gz
path is '/nix/store/hd5pks6fghz2v7g6wwhr9d6gh2ba7ysb-v1.2.3.tar.gz'
1rj9kz21r59cswfpczp5dcmvchbbmybv661iyycaiii2z5gh0h7i
```
So the conclusion is that it is not a problem of Xournal++ but other packages required by Xournal++.
