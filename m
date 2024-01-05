From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather: 2.6.1 -> 2.6.2
Date: Fri, 05 Jan 2024 10:41:03 +0000
Message-ID: <278886.r1805718996@nixpkgs.nixlore.dev>
In-Reply-To: <278886@nixpkgs.nixlore.dev>
References: <278886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278886#pullrequestreview-1805718996
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

2.6.2 switched to vendored `bc-ur` because we're like the only distro packaging it.

It looks like it detects our `bc-ur` and builds properly without any other changes.

missing `bc-ur`
```
feather> -- Could not find installed BCUR, using vendored library instead
feather> -- BCUR PATH /build/source/src/third-party
feather> -- BCUR LIBRARY bcur_static
```

`bc-ur` in `buildInputs`
```
-- BCUR PATH /nix/store/calbi3z2hm0xmpbxvq5x81s0ljw2nbbd-bc-ur-0.3.0/include
-- BCUR LIBRARY /nix/store/calbi3z2hm0xmpbxvq5x81s0ljw2nbbd-bc-ur-0.3.0/lib/libbcur.a
```

The wallet part itself works properly, tested with Ledger

Reviewed-by: surfaceflinger <surfaceflinger@users.noreply.github.com>
