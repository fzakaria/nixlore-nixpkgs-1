From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: enable modesetting by default on driver versions >= 535
Date: Mon, 05 Aug 2024 00:43:40 +0000
Message-ID: <326369.c2267978179@nixpkgs.nixlore.dev>
In-Reply-To: <326369@nixpkgs.nixlore.dev>
References: <326369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326369#issuecomment-2267978179
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IDK why but this broke Xorg in my 5600G + RTX 3060 rig on 24.05 stable

```
hardware.nvidia.modesetting.enable = false;
```
solved the issue

Xorg log fails with the following log failing `display-manager.service` in the process:

```
[ 41953.437] (II) Initializing extension XFree86-VidModeExtension
[ 41953.437] (II) Initializing extension XFree86-DGA
[ 41953.438] (II) Initializing extension XFree86-DRI
[ 41953.438] (II) Initializing extension DRI2
[ 41953.438] (EE) modeset(G0): Failed to create pixmap
[ 41953.438] (EE) 
Fatal server error:
[ 41953.438] (EE) failed to create screen resources(EE) 
[ 41953.438] (EE) 
Please consult the The X.Org Foundation support 
	at http://wiki.x.org
 for help. 
[ 41953.438] (EE) Please also check the log file at "/var/log/X.0.log" for additional information.
[ 41953.438] (EE) 
[ 41953.438] (II) AIGLX: Suspending AIGLX clients for VT switch
[ 41953.482] (EE) Server terminated with error (1). Closing log file.
```
