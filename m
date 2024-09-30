From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qgroundcontrol: fix qgroundcontrol module
Date: Mon, 30 Sep 2024 17:13:55 +0000
Message-ID: <336183.c2383748381@nixpkgs.nixlore.dev>
In-Reply-To: <336183@nixpkgs.nixlore.dev>
References: <336183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336183#issuecomment-2383748381
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not entirely a fan of this homegrown wrapper stuff. @NixOS/security wdyt?

Also not a big fan of having something called `mkSecurityWrapper` maintained out of tree (it makes things annoying to audit when needed) and it does not look like something that is or should be often needed.

In this case do we need it? From a quick glance `qgroundcontrol` seems to do quite a lot so the corresponding attack surface is not small. I'm not sure if we are gaining a lot from a security perspective by adding complexity to run this app in the `dialout` group. It feels like 

Maybe it would be preferable to document the possible solutions and let the end users do the choice that best fit their needs. Most likely it is either going to be:
* write your own udev rule to let your standard user access your device
* add your user to the `dialout` group because you do not care about restricting it further
