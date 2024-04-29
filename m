From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Mon, 29 Apr 2024 09:11:42 +0000
Message-ID: <302759.c2082226769@nixpkgs.nixlore.dev>
In-Reply-To: <302759@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#issuecomment-2082226769
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not exist (https://github.com/kalekseev/nixpkgs/blob/playwright-core/pkgs/development/web/playwright/driver.nix#L195):
```
BROWSERS_JSON=${driver}/package/browsers.json
```
browsers.json does exists here: ${driver}/browsers.json

Then after fixing this locally, I can not run any tests but the ones using chromium (it seems that webkit and firefox are missing from playwright-core.browsers)

EDIT:
yeah, its only chromium:
```
❯  nix-build -A playwright-core.browsers
/nix/store/20fkv23yk5l9q6gzpc535sx3fgm8d3lr-playwright-browsers-chromium
❯  ls /nix/store/20fkv23yk5l9q6gzpc535sx3fgm8d3lr-playwright-browsers-chromium
chromium-1112  ffmpeg-1009
```
