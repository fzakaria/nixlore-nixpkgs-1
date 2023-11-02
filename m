From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joycond-cemuhook: init at unstable-2023-08-09
Date: Thu, 02 Nov 2023 07:34:41 +0000
Message-ID: <264419.r1709593692@nixpkgs.nixlore.dev>
In-Reply-To: <264419@nixpkgs.nixlore.dev>
References: <264419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264419#pullrequestreview-1709593692
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately, I lack the required hardware to test whether the package works.
```
Error: A required kernel module is missing.
  Supported modules: ['hid_nintendo', 'hid_nx']
```
I assume you have the required hardware to test?

In any case, the package needs to be referenced somewhere (otherwise it is not available to users). New packages are usually put in the pkgs/by-name hierarchy. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package (step 2)

PS: when applications require specific kernel modules, usually a `programs.<name>.enable` nixos option is added that adds the modules to `boot.kernelModules`. See e.g. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/droidcam.nix. If you want to, you can try adding such an option for this package.
