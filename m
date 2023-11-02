From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joycond-cemuhook: init at unstable-2023-08-09
Date: Thu, 02 Nov 2023 07:55:22 +0000
Message-ID: <264419.c1790235325@nixpkgs.nixlore.dev>
In-Reply-To: <264419@nixpkgs.nixlore.dev>
References: <264419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264419#issuecomment-1790235325
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume you have the required hardware to test?
Ah yes I do. I didn't realize it had a dependency on that kernel module, I'll make note of that.
I actually have another question about the dependencies. This program doesn't really work without "joycond" running. Should that be added as a dependency as well, or should that be left to the user?

> In any case, the package needs to be referenced somewhere (otherwise it is not available to users). New packages are usually put in the pkgs/by-name hierarchy. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package (step 2)
I'll move it over there, then. I figured since `joycond` was in the linux subdir, I'd put this one there too (since this program has a dependency on it).

> PS: when applications require specific kernel modules, usually a `programs.<name>.enable` nixos option is added that adds the modules to `boot.kernelModules`. See e.g. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/droidcam.nix. If you want to, you can try adding such an option for this package.

I think I'll try doing this! It's my first package that I'm actually creating a pull for, so I'm just kinda learning as I go.
