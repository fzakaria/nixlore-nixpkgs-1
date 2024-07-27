From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot pass in spaces with --add-flags with makeBinaryWrapper
Date: Sat, 27 Jul 2024 20:49:02 +0000
Message-ID: <330471.c2254251026@nixpkgs.nixlore.dev>
In-Reply-To: <330471@nixpkgs.nixlore.dev>
References: <330471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330471#issuecomment-2254251026
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, it doesn't matter for the current implementation. Though, with structuredAttrs we could implement makeWrapper differently, using derivation arguments. E.g.

```nix
stdenv.mkDerivation {
...
wrapPrograms = [
  {
    path = "bin/example";
    addFlags = [ "--cmd" "foo bar" ];
  }
];
}
```
