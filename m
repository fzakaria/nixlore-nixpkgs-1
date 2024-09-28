From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: replace unlicensed Apple emoji
Date: Sat, 28 Sep 2024 19:34:23 +0000
Message-ID: <337161.c2380874677@nixpkgs.nixlore.dev>
In-Reply-To: <337161@nixpkgs.nixlore.dev>
References: <337161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337161#issuecomment-2380874677
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone wondering why the emojis changed and stumbled across this PR, an [overlay](https://github.com/stephen-huan/nixos-config/commit/c1af29d21687f8237df2ec8cff263b6344f83e86) to revert the change is

```nix
final: prev:

let
  self = prev.signal-desktop;
in
{
  # revert https://github.com/NixOS/nixpkgs/pull/337161
  signal-desktop = self.overrideAttrs (previousAttrs: {
    src = final.fetchurl {
      inherit (previousAttrs.src) url;
      hash = "";
    };

    nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [ final.dpkg ];

    unpackPhase = ''
      runHook preUnpack

      dpkg-deb -x $src .

      runHook postUnpack
    '';

    installPhase =
      let
        lines = final.lib.splitString "\n" previousAttrs.installPhase;
        line =
          "# Copy the Noto Color Emoji PNGs into the ASAR contents. See `src`";
        index = final.lib.lists.findFirstIndex (x: x == line) null lines;
      in
      builtins.concatStringsSep "\n"
        ((final.lib.take index lines) ++ [ "runHook postInstall" ]);
  });
}
```

> I considered offering a `withUnfree` flag to allow the use of the bundled and downloaded Apple emoji, but it meaningfully complicates the derivation. If people feel very strongly about keeping the unlicensed Apple emoji, I can rework this change to add a flag at the cost of additional code complexity. (Although it’s arguably more `lib.licenses.illegal` than `lib.licenses.unfree`…)

I can only speak for myself, but I would prefer a flag. I understand why nixpkgs doesn't want to take risks here, so I don't feel strongly about adding the flag (and letting individual users overlay if they so prefer).
