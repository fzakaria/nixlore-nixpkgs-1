From: "KneeCapStealer" <KneeCapStealer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: _7zz
Date: Thu, 07 Nov 2024 15:04:39 +0000
Message-ID: <353119.c2462466348@nixpkgs.nixlore.dev>
In-Reply-To: <353119@nixpkgs.nixlore.dev>
References: <353119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353119#issuecomment-2462466348
X-GitHub-Login: KneeCapStealer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using flakes, so I should have the latest packages I think. However I spoke too soon, I found a packageOverride argument to the php package, and after a while got this to fix my issue:
```nix
nixpkgs.config.packageOverrides = pkgs: {
  _7zz = (pkgs._7zz.override { useUasm = true; });      
};
```
