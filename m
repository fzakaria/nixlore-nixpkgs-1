From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.kernels.*: "source/rust/Makefile: No such file or directory" when try to generate rust-analyzer project file
Date: Fri, 20 Mar 2026 16:25:21 +0000
Message-ID: <386164.c4099389215@nixpkgs.nixlore.dev>
In-Reply-To: <386164@nixpkgs.nixlore.dev>
References: <386164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386164#issuecomment-4099389215
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Note:** I need to patch the generated rust-project.json with this command after generate it with `make -C $LINUX_MODULES_FOLDER/build M=$(pwd) rust-analyzer` command

```bash
sed -i "s|${LINUX_MODULES_FOLDER}/source|${LINUX_KERNEL_SRC}|g" rust-project.json
```

With my env defined as below 

```nix
  LINUX_MODULES_FOLDER = "${linux.dev}/lib/modules/${linux.modDirVersion}";
  LINUX_KERNEL_SRC = "${linux.src}";
```

Because the generated rust-project.json point to lib.rs modules but it's not included in **dev** out.

@alyssais @K900 For you, it's okay or i need also to include .rs files in dev output ? like .h 

**EDIT:** I don't know if docs exists about out of tree modules developments in NixOS to update it also.
