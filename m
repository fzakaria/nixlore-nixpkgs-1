From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent-enhanced: 4.6.7.10 -> 5.0.2.10; add nox variant
Date: Fri, 29 Nov 2024 08:10:52 +0000
Message-ID: <358112.c2507287814@nixpkgs.nixlore.dev>
In-Reply-To: <358112@nixpkgs.nixlore.dev>
References: <358112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358112#issuecomment-2507287814
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azuwis It seems to build and work.

```
{
enhancedSupport ? false,
}:

stdenv.mkDerivation (finalAttrs: {
  pname =
    "qbittorrent"
    + lib.optionalString (enhancedSupport) "-enhanced"
    + lib.optionalString (!guiSupport) "-nox";
  version = "5.0.2" + lib.optionalString (enhancedSupport) ".10";

  src =
    if enhancedSupport then
      fetchFromGitHub {
        owner = "c0re100";
        repo = "qBittorrent-Enhanced-Edition";
        rev = "release-${finalAttrs.version}";
        hash = "sha256-9RCG530zWQ+qzP0Y+y69NFlBWVA8GT29dY8aC1cvq7o=";
      }
    else
      fetchFromGitHub {
        owner = "qbittorrent";
        repo = "qBittorrent";
        rev = "release-${finalAttrs.version}";
        hash = "sha256-JIURzAkVNYjHAx8yY0WaKNK4N/z9ndqjk0EXkJH9AzY=";
      };
```
Then I'm guessing in all-packages.nix, it would be:
```
qbittorrent-nox = qbittorrent.override { guiSupport = false; };
qbittorrent-enhanced = qbittorrent.override { enhancedSupport = true; };
qbittorrent-enhanced-nox = qbittorrent-enhanced.override { guiSupport = false; };
//OR
qbittorrent-enhanced-nox = qbittorrent.override {  enhancedSupport = true; guiSupport = false; };
//Don't know which, probably the latter?
```

@ByteSudoer Would you mind if I did the above, deleted the `/qbittorrent-enhanced/package.nix` and add you to the qbittorrent maintainer list instead?
