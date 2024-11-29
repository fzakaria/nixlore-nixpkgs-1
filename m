From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent-enhanced: 4.6.7.10 -> 5.0.2.10; add nox variant
Date: Fri, 29 Nov 2024 09:14:17 +0000
Message-ID: <358112.c2507386854@nixpkgs.nixlore.dev>
In-Reply-To: <358112@nixpkgs.nixlore.dev>
References: <358112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358112#issuecomment-2507386854
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about this?
```
stdenv.mkDerivation (finalAttrs: {
  pname =
    "qbittorrent"
    + lib.optionalString enhancedSupport "-enhanced"
    + lib.optionalString (!guiSupport) "-nox";
  version = if enhancedSupport then "5.0.2.10" else "5.0.2";
  owner = if enhancedSupport then "c0re100" else "qbittorrent";
  repo = if enhancedSupport then "qBittorrent-Enhanced-Edition" else "qBittorrent";
  hash =
    if enhancedSupport then
      "sha256-9RCG530zWQ+qzP0Y+y69NFlBWVA8GT29dY8aC1cvq7o="
    else
      "sha256-JIURzAkVNYjHAx8yY0WaKNK4N/z9ndqjk0EXkJH9AzY=";

  src = fetchFromGitHub {
    inherit (finalAttrs) owner repo hash;
    rev = "release-${finalAttrs.version}";
  };
  

  meta = {
    description =
      "Featureful free software BitTorrent client"
      + lib.optionalString enhancedSupport " (Enhanced Edition with additional features)";
    homepage = "https://github.com/${finalAttrs.owner}/${finalAttrs.repo}";
    changelog = "https://github.com/${finalAttrs.owner}/${finalAttrs.repo}/blob/release-${finalAttrs.version}/Changelog";
```
Does this still feel too complicated?
