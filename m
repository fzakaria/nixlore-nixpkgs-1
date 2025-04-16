From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Wed, 16 Apr 2025 18:57:46 +0000
Message-ID: <397036.c2810476833@nixpkgs.nixlore.dev>
In-Reply-To: <397036@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2810476833
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the [new version](https://github.com/NixOS/nixpkgs/pull/393649#issuecomment-2810197298), but it behaves no different that the previous version:

*   `ZoomLauncher` still won't work after `patchelf` (prints many `XXXXX` and terminates), it needs the elf loader trick
*   `zoom` still won't work after `patchelf` (eats all RAM), it needs the elf loader trick
*   `ZoomWebviewHost` still won't work, no matter what I do, thereby breakting the dashboard and causing high system load as long as the main window is open

Hence, I added the new version to this PR's branch and rebased onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/2631b0b7abcea6e640ce31cd78ea58910d31e650).  The result works fine: I repeated all the tests listed in the PR text (with the exception of hearing of and speaking to other participants), and things still work as expected.
