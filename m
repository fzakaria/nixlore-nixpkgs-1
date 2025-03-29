From: "mrubli" <mrubli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stm32cubemx: Can't initiate JxBrowser engine
Date: Sat, 29 Mar 2025 14:47:27 +0000
Message-ID: <272342.c2763405973@nixpkgs.nixlore.dev>
In-Reply-To: <272342@nixpkgs.nixlore.dev>
References: <272342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272342#issuecomment-2763405973
X-GitHub-Login: mrubli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, the myST login was still broken in the latest STM32CubeMX 6.14 that's currently on nixpkgs-unstable. The root cause was similar, though: a failure of the Chromium/JxBrowser process to launch because of a missing `libudev.so.1`.

My solution was to add a dependency on `systemd`, which provides libudev. With this change, the exception during startup and the one after clicking the log-in button, are gone, and everything works as expected.

I've made a PR with this: #394337

(FWIW: That PR also fixes nasty bug that prevented software package index updates from working properly. The update downloaded just fine but the list of packages remained unchanged. In my case TouchGFX 4.25 wouldn't show up, no matter how often I tried. Anyway, details are in that PR and the corresponding commit messages.)
