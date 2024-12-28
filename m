From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmraid: patch dmevent_tool.c to compile on modern gcc versions (#367926)
Date: Sat, 28 Dec 2024 00:55:26 +0000
Message-ID: <368470.r2524454758@nixpkgs.nixlore.dev>
In-Reply-To: <368470@nixpkgs.nixlore.dev>
References: <368470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368470#pullrequestreview-2524454758
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This fixed the build for me, thanks!

Here's an overlay for anyone else that wants this fix on the current `nixos-unstable`.

```nix
dmraid = prev.dmraid.overrideAttrs (oA: {
  patches = oA.patches ++ [
    (prev.fetchpatch2 {
      url = "https://raw.githubusercontent.com/NixOS/nixpkgs/f298cd74e67a841289fd0f10ef4ee85cfbbc4133/pkgs/os-specific/linux/dmraid/fix-dmevent_tool.patch";
      hash = "sha256-MmAzpdM3UNRdOk66CnBxVGgbJTzJK43E8EVBfuCFppc=";
    })
  ];
});
```

Reviewed-by: newAM <newAM@users.noreply.github.com>
