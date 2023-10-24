From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: partially revert #181674
Date: Tue, 24 Oct 2023 04:17:43 +0000
Message-ID: <262135.c1776514768@nixpkgs.nixlore.dev>
In-Reply-To: <262135@nixpkgs.nixlore.dev>
References: <262135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262135#issuecomment-1776514768
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ubuntu and Pop!_OS on the other hand shouldn't as they have have [different rules](https://github.com/pop-os/nvidia-graphics-drivers/blob/master/debian/71-nvidia.rules) with [custom C program that creates devices](https://github.com/pop-os/nvidia-graphics-drivers/blob/master/debian/device-create/ub-device-create.c).

FWIW I've written something similar in haskell here: [nvidia-dev](https://github.com/cidkidnix/nvidia-dev). It's probably nowhere near as comprehensive (currently) though it does end up setting up the nodes properly. It also doesn't have hardcoded MAJOR deviceIDs. some MINOR ids are currently hardcoded

Though I have tested this PR and it seems to work fine, I've ended up disabling the udev rules on my local machine and just use my thing now.

Maybe we should look into writing or modifying the Pop!_OS c program to fit our needs instead of hardcoding device numbers in the udev rules
