From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Mon, 16 Dec 2024 09:09:15 +0000
Message-ID: <359365.c2545006100@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2545006100
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro Thank you for taking the time for testing. ❤️

> Channel nixos and stateVersion set to 24.11 but uname -a shows I'm under 25.05 (waagent seems to run fine).

The reason you are seeing 24.11 is because the default system channel is still set to `24.11` as of today in master branch, see: https://github.com/NixOS/nixpkgs/blob/a9a3e341c6bc326e5a3de9324c33ba283f7ce242/nixos/modules/config/nix-channel.nix#L73C1-L74C1

> Result generated is no longer a disk.vhd for the test flake but more something like nixos-image-azure-25.05.20241212.ec68a18-x86_64-linux.vhd (building a configuration with stateVersion set to 24.11 or 25.05 doesn't change the output format, it still build a nixos-image-azure-25.05.date.<hash>-x86_64-linux.vhd.

This is introduced recently by PR #359339. Since then the image name would follow `image.fileName` configuration. I have updated my flake and specified `image.fileName = "disk.vhd"` to avoid confusion.

> sudo nixos-rebuild switch yields this error (note nix-channel --update does work and nix-shell -p do work) :

The `/etc/nixos/configuration.nix` inside the image is copied from `azure-config-user.nix` and does not reflect the actual configuration of the generated image. Thus, in my testing I have been rebuilding from flake instead of directly running `sudo nixos-rebuild switch`. I am open to any suggestions on improving this experience.

> did you export specific NIX_PATH variable or am I testing in the wrong way ? (I'm using a bit of a modified version for this script : https://github.com/rudesome/nixos-on-azure/blob/master/upload-image.sh)

I did not export specific `NIX_PATH` (at least my modifications does not introduce any new exports). I think this is irrelevant with the script you are using and you are testing the right way.

> waagent crashes at the moment => making the VM unable to join the Internet (logging into the serial console is still possible),

I added a default `OS.OpensslPath` configuration in the latest iteration to fix this.

![image](https://github.com/user-attachments/assets/4ad3d41e-8a0a-4355-816e-ff357e5f481c)
