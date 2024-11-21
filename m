From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: prl-tools (Parellel Tools)
Date: Thu, 21 Nov 2024 16:33:23 +0000
Message-ID: <357917.c2491718945@nixpkgs.nixlore.dev>
In-Reply-To: <357917@nixpkgs.nixlore.dev>
References: <357917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357917#issuecomment-2491718945
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an issue that needs to be fixed upstream. You may try LTS kernel version at the moment for mitigation.

Referring to https://kb.parallels.com/129963, 6.8 is the highest officially supported kernel version as of today.

---

`SetPageError()` has been removed since 6.11. The developer from Parallels needs to update the implementation of `prlfs_writepage` following similar pattern of https://github.com/torvalds/linux/commit/0c2d140c1f73f610c7e3f71888e1a50d770117e0
