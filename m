From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Mon, 29 Jul 2024 12:04:32 +0000
Message-ID: <314998.c2255750951@nixpkgs.nixlore.dev>
In-Reply-To: <314998@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2255750951
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really like how complicated all the option defaults are becoming

Agreed. I don't like putting them into all-packages though. I have two ideas:
1. Make qemu-user (and qemu-utils) separate packages, get rid of most of the options. Sadly, the separate definitions aren't quite as small as you might think. [Here's](https://github.com/jcaesar/sysflake/blob/42f93893b6bad1d3c39c1b75739e7d30de8be424/pkgs/qemu-user.nix) how that would look.
2. Put the overrides into a separate file and define `qemu-user = qemu.override (import ../aplications/virtualization/qemu/qemu-user-overrides.nix);` in all-packages.

But I sure wouldn't be unhappy about doing that in a separate PR.
