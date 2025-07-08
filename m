From: "vitto4" <vitto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zeronsd: acl permissions, missing mask
Date: Tue, 08 Jul 2025 16:04:56 +0000
Message-ID: <402359.c3049515982@nixpkgs.nixlore.dev>
In-Reply-To: <402359@nixpkgs.nixlore.dev>
References: <402359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402359#issuecomment-3049515982
X-GitHub-Login: vitto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I execute the rebuild-switch the error is fixed, but If I do another reboot the error come back!

Using the latest version of the package (as of commit [`1c1c9b3`](https://github.com/NixOS/nixpkgs/commit/1c1c9b3f5ec0421eaa0f22746295466ee6a8d48f)), I still get this exact behaviour :c

The service fails with `Permission denied (os error 13)` unless I first manually add the `tmpfiles.rules` to my own config (even though it's already included in the package ?) and then rebuild-switch.
After a reboot, it breaks again until next rebuild-switch.
