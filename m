From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma + Microsoft Edge: install site as app - fails to launch "Could not find the program"
Date: Sat, 13 Sep 2025 05:45:45 +0000
Message-ID: <356815.c3287623585@nixpkgs.nixlore.dev>
In-Reply-To: <356815@nixpkgs.nixlore.dev>
References: <356815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356815#issuecomment-3287623585
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this in the latest version. This happens because the upstream uses microsoft-edge-stable as its binary name.

Adding a symlink during postInstall fixes this.

If you need a fix ASAP, this overlay can be used:
```
  nixpkgs.overlays = [
    (import ./edge.nix)
  ];

```
Then save the following as edge.nix in the same directory as configuration.nix:
```
self: super: {
  microsoft-edge = super.microsoft-edge.overrideAttrs (old: {
    postInstall = (old.postInstall or "") + ''
      (cd $out/bin && ln -s microsoft-edge microsoft-edge-stable)
    '';
  });
}
```
I was able to successfully install a Fastmail PWA and launch it through the taskbar and menu icons.

I will add this fix directly to the package later.
