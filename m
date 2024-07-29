From: "sedrubal" <sedrubal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensnitch: Setting `services.opensnitch.settings.ProcMonitorMethod` causes error
Date: Mon, 29 Jul 2024 21:10:39 +0000
Message-ID: <330935.c2257014528@nixpkgs.nixlore.dev>
In-Reply-To: <330935@nixpkgs.nixlore.dev>
References: <330935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330935#issuecomment-2257014528
X-GitHub-Login: sedrubal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround is to add this to the nixos config:

```nix
services.opensnitch.settings.Ebpf.ModulesPath = lib.mkForce "${config.boot.kernelPackages.opensnitch-ebpf}/etc/opensnitchd";
```
