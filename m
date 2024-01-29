From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking package regressions with electron 25
Date: Mon, 29 Jan 2024 17:29:13 +0000
Message-ID: <265125.c1915226728@nixpkgs.nixlore.dev>
In-Reply-To: <265125@nixpkgs.nixlore.dev>
References: <265125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265125#issuecomment-1915226728
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started working on Feishin [here](https://github.com/NixOS/nixpkgs/compare/master...ciferkey:nixpkgs:master).

It looks like its failing: 
 1. to find the icon file
 2. something with the mesa version its built against being too old

```
❯ feishin
12:22:46.039 › APPIMAGE env is not defined, current application is not an AppImage
Error: Failed to load image from path '/nix/store/07x42k2rgldgrpivmcjvc6alljamsj4l-feishin-0.5.3/share/feishin/app.asar/assets/icons/icon.png'
    at /nix/store/07x42k2rgldgrpivmcjvc6alljamsj4l-feishin-0.5.3/share/feishin/app.asar/dist/main/main.js:14:524522
    at /nix/store/07x42k2rgldgrpivmcjvc6alljamsj4l-feishin-0.5.3/share/feishin/app.asar/dist/main/main.js:14:525223
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
```

For 1 it looks like the directory might be `app.asar.unpacked` rather than `app.asar`. Does that involve a change somewhere in the `installPhase`?
