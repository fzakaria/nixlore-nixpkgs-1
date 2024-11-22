From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ciscoPacketTracer8: fix script modules
Date: Fri, 22 Nov 2024 19:53:03 +0000
Message-ID: <356289.c2494687627@nixpkgs.nixlore.dev>
In-Reply-To: <356289@nixpkgs.nixlore.dev>
References: <356289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356289#issuecomment-2494687627
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor complaint but the way the `-unwrapped` package is currently defined makes it kinda hard to override the source; 
what if i do not want to use the stateful/non-reproducible `prefetch-url`?

the only thing i was able to come up with is
- copy the `ciscoPacketTracer8` derivation into my repo
- call `callPackage` on it and override `requireFile` with `fetchurl` (hacky~)
```nix
ciscoPacketTracer8' = (callPackage ./ciscoPacketTracer8.nix {
  requireFile = _: fetchurl {
    url = "https://.../cisco/Packet_Tracer822_amd64_signed.deb";
    sha256 = "6cd2b8891df92d2cad8b6fdc47480fc089de085c4f3fe95eb80d5450a2a7f72d";
  };
});
```
