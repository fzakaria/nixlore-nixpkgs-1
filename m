From: "pomcom" <pomcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Fri, 17 May 2024 05:57:35 +0000
Message-ID: <310121.c2116765320@nixpkgs.nixlore.dev>
In-Reply-To: <310121@nixpkgs.nixlore.dev>
References: <310121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310121#issuecomment-2116765320
X-GitHub-Login: pomcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its possible to download it directly using: `https://softwareupdate.vmware.com/cds/vmw-desktop/ws/17.5.1/23298084/linux/core/`.
I am a bit confused, since the derivation used a `.bundle` file before, now there seems only a `.bundle.tar` available. 

I tried to adjust the derivation, but since its the first time i am trying that i failed:

```
# old url
 # src = fetchurl {
  #   url = "https://download3.vmware.com/software/WKST-${builtins.replaceStrings ["."] [""] version}-LX/VMware-Workstation-Full-${version}-${build}.x86_64.bundle";
  #   sha256 = "sha256-qmC3zvKoes77z3x6UkLHsJ17kQrL1a/rxe9mF+UMdJY=";
  # };

# new url
  src = fetchurl {
  url = "https://softwareupdate.vmware.com/cds/vmw-desktop/ws/${version}/${build}/linux/core/VMware-Workstation-${version}-${build}.x86_64.bundle.tar";
  sha256 = "sha256-4kA5zi9roCOHWSpHwEsRehzrlAgrm/lugSLpznPIYRw=";
  
```
 I tried to extract the `.bundle` file from the `.tar` archive in the unpack-phase like so:

```
  unpackPhase = ''
  tar -xf $src

  bundle_file=$(find . -name "VMware-Workstation-*.bundle")

  ${vmware-unpack-env}/bin/vmware-unpack-env -c "sh $bundle_file --eulas-agreed --console --required --extract=unpacked"


``` 
Building give me this error: 

```
   > Running phase: unpackPhase
       > /nix/store/...9-VMware-Workstation-17.5.1-23298084.x86_64.bundle.tar: /nix/store/l...-VMware-Workstation-17.5.1-23298084.x86_64.bundle.tar: cannot execute binary file
```
 
 Perhaps someone with more experience has a clue as to whether this is the right approach or how exactly to proceed?
