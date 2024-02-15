From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312Full is broken on macOS
Date: Thu, 15 Feb 2024 21:31:00 +0000
Message-ID: <289113.c1947372131@nixpkgs.nixlore.dev>
In-Reply-To: <289113@nixpkgs.nixlore.dev>
References: <289113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289113#issuecomment-1947372131
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assertion was introduced in #285158, ping @mweinelt.

All the `python*Full` derivations override `bluezSupport = true`, regardless of platform. For example:

```nix
  python312Full = python312.override {
    self = python312Full;
    pythonAttr = "python312Full";
    bluezSupport = true;
    x11Support = true;
  };
```
