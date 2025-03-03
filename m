From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bs-manager: Launches plain white window on unstable
Date: Mon, 03 Mar 2025 10:16:18 +0000
Message-ID: <386591.c2693881697@nixpkgs.nixlore.dev>
In-Reply-To: <386591@nixpkgs.nixlore.dev>
References: <386591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386591#issuecomment-2693881697
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After bisecting this, I found https://github.com/NixOS/nixpkgs/pull/384865

CC @TomaSajt

```
# bad: [026d1f47ea04f80c8c06429d2e9bd16609d5dd69] linuxPackages.nvidiaPackages.vulkan_beta: 550.40.85 -> 570.123.01 (#386046)
# good: [e1fb43f4633a91a015b9684e2b56f8e583c3c042] fwupd: use libredirect.hook (#385611)
git bisect start '026d1f47ea04' 'e1fb43f4633a'
# bad: [f5090d4920dfce82eb1c8f53e653541290391206] perlPackages.SearchXapian: remove at 1.2.25.5
git bisect bad 0000000000000000000000000000000000000000
# good: [47c271667487cdcaa24c88d9b18b2df2bc47c30f] voicevox-engine: 0.22.2 -> 0.23.0; voicevox: 0.22.4 -> 0.23.0 (#385895)
git bisect good 0000000000000000000000000000000000000000
# bad: [54b7b07b9d2d0323f550109b1b6343fc6888756f] electron-bin: don't wrap inside libexec (#384865)
git bisect bad 0000000000000000000000000000000000000000
# good: [2e8dff0af32d9506eb410dc2d00e28c7db601ea6] cherry-studio: init at 1.0.1 (#382728)
git bisect good 0000000000000000000000000000000000000000
# good: [f5f7e407cc31de13b90e443f961af1119b16c2c8] stylelint: 16.14.1 -> 16.15.0 (#385966)
git bisect good 0000000000000000000000000000000000000000
# good: [d3563e6b7c0141a474ac669c9c87853d866ae69e] vimPlugins: resolve github repository redirects
git bisect good 0000000000000000000000000000000000000000
# good: [9114ab05304c83c930673fee79948b3fb14acd9a] vimPlugins: update on 2025-02-28 (#385809)
git bisect good 0000000000000000000000000000000000000000
# bad: [aa3ba4cb2314c81f4de495a2d99fe60705311a5a] electron-bin: don't wrap inside libexec
git bisect bad 0000000000000000000000000000000000000000
# first bad commit: [aa3ba4cb2314c81f4de495a2d99fe60705311a5a] electron-bin: don't wrap inside libexec
```
