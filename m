From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Sat, 21 Dec 2024 04:26:23 +0000
Message-ID: <359365.c2557990653@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2557990653
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In order to crossCompile, I've added the following to my local configuration 
> 
> > boot.binfmt.emulatedSystems = [ "aarch64-linux" ];
> 
> 
> 
> This uses qemu to emulate arm in order to crossCompile the flake I believe, I was thus able to build the flake for `aarch64`, however after uploading it on Azure (the built VHD), it states that 
> 
> 
> 
> > the VM Image is not supported for Arm64
> 
> ![image](https://github.com/user-attachments/assets/0335505c-21b4-4b96-9aa9-2e3959c47f74)
> 
> 
> 
> I wasn't able to test `aarch64`, trying to still boot the image as `x64`, it cannot find the OS : 
> 
> ![image](https://github.com/user-attachments/assets/a08deba0-d283-4a5a-9a98-948b860cc92e)
> 
> 
> 
> Were you able to test `arm64` on Azure @codgician ?

The VM image also needs to be created as Arm64, which require you to create an Azure Compute Gallery. I personally use Terraform (Terranix) to deploy my Azure resources, you can refer here to get the overall idea: https://github.com/codgician/serenitea-pot/blob/main/packages/terraform-config/celestia/vms/lumine/image.nix

Also this stackoverflow post could be helpful: https://stackoverflow.com/questions/75574115/create-azure-arm64-image-from-vhd
