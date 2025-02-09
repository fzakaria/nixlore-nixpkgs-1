From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: rendering on Asahi Linux broken with `nixpkgs` version but works with `AppImage`
Date: Sun, 09 Feb 2025 03:20:14 +0000
Message-ID: <379886.c2646047508@nixpkgs.nixlore.dev>
In-Reply-To: <379886@nixpkgs.nixlore.dev>
References: <379886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379886#issuecomment-2646047508
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CathalMullan that makes sense, since Electron 34 uses Chromium 132 which contains this bug. Thank you for the workaround.

Chromium does not seem to be interested in backporting the fix to to Chromium 132, and this issue affects all apps using Electron 34. Is there some way that nixpkgs can mitigate the impact of this bug? Some potential ideas:
- Use an older version of Chromium to build Electron 34 (not sure if this would build)
- Downgrade build inputs from Electron 34 to Electron 33 (may not work for apps which use Electron 34-specific features)
- Backport the fix ourselves and maintain it as a patch to Chromium 132 (increases maintenance overhead)
