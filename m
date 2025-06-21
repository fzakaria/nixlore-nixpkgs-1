From: "SuperMewio" <SuperMewio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-host-modules
Date: Sat, 21 Jun 2025 22:33:54 +0000
Message-ID: <411835.c2993800503@nixpkgs.nixlore.dev>
In-Reply-To: <411835@nixpkgs.nixlore.dev>
References: <411835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411835#issuecomment-2993800503
X-GitHub-Login: SuperMewio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly, I am new to NixOS so excuse my lack of knowledge. I was previously dailying Arch for several years.

I am also having this issue. It is preventing me from being able to keep my system up to date.

I had done some research, is it related to this issue? 
https://github.com/dell/dkms/pull/514#issuecomment-2821267860

This had to be modified for vmware to build on Arch. https://aur.archlinux.org/packages/vmware-workstation

```
New package version released: 17.6.3-9

Changelog:

Update the dkms.conf.in CLEAN rule. Thanks to @dkadioglu for the heads up!

I tried creating a patch suggested by another on reddit but apparently dkms.conf.in does not exist.
```

```
vmware-workstation.overrideAttrs (_: prev: {
  postPatch = prev.postPatch + ''
    substituteInPlace dkms.conf.in \
      --replace 'CLEAN="make clean"' 'CLEAN=true'
  '';
}
```
