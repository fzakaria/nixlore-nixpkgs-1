From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/binfmt: Add support for using statically-linked QEMU (continuation of #160802)
Date: Fri, 19 Apr 2024 03:16:29 +0000
Message-ID: <300070.rc1571711299@nixpkgs.nixlore.dev>
In-Reply-To: <300070.patch.2a913d61adb4@nixpkgs.nixlore.dev>
References: <300070@nixpkgs.nixlore.dev> <300070.patch.2a913d61adb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300070#discussion_r1571711299
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
> @@ -30,6 +30,7 @@ let
>  
>    getEmulator = system: (lib.systems.elaborate { inherit system; }).emulator pkgs;

What @Ericson2314 probably means is to simply optionally do this:

```suggestion
  getEmulator = system: (lib.systems.elaborate { inherit system; }).emulator pkgsStatic;
```
