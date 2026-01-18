From: "WillNilges" <WillNilges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox breaks with kernel 6.12
Date: Sun, 18 Jan 2026 18:18:16 +0000
Message-ID: <363887.c3765568758@nixpkgs.nixlore.dev>
In-Reply-To: <363887@nixpkgs.nixlore.dev>
References: <363887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363887#issuecomment-3765568758
X-GitHub-Login: WillNilges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


👋🏻 Are you sure 6.16 onwards does not need the parameter? I am on 6.18.2 and I still get the following trying to boot a VM:
```
AMD-V is being used by another hypervisor (VERR_SVM_IN_USE).
VirtualBox can't enable the AMD-V extension. Please disable the KVM kernel extension, recompile your kernel and reboot (VERR_SVM_IN_USE).
Result Code:
NS_ERROR_FAILURE (0x80004005)
Component:
ConsoleWrap
Interface:
IConsole {6ac83d89-6ee7-4e33-8ae6-b257b2e81be8}
```

Relevant NixOS config lines:
```
  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = ["wilnil"];
```

Adding the suggested kernel param (`boot.kernelParams = [ "kvm.enable_virt_at_load=0" ];`) fixes the issue, but I am not sure what the consequences of that are.
