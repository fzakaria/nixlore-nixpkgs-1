From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 05 Feb 2024 09:50:35 +0000
Message-ID: <285660.c1926592592@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-1926592592
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.

Okay, so, I was able to reproduce this issue by running PenTablet from withing a framebuffer tty. Clearly both KDE and Pantheon set the QT variables, when you don't have them the app fails.
[6b83b83](https://github.com/NixOS/nixpkgs/pull/285660/commits/6b83b83c38ead460959b19b4ff9ab7418ee89ee5), at least for me, fixed it, I don't get the error now
