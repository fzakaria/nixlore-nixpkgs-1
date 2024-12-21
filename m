From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Sat, 21 Dec 2024 04:18:27 +0000
Message-ID: <359365.c2557988810@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2557988810
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to crossCompile, I've added the following to my local configuration 
> boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

This uses qemu to emulate arm in order to crossCompile the flake I believe, I was thus able to build the flake for `aarch64`, however after uploading it on Azure (the built VHD), it states that 

> the VM Image is not supported for Arm64
![image](https://github.com/user-attachments/assets/0335505c-21b4-4b96-9aa9-2e3959c47f74)

I wasn't able to test `aarch64`, trying to still boot the image as `x64`, it cannot find the OS : 
![image](https://github.com/user-attachments/assets/a08deba0-d283-4a5a-9a98-948b860cc92e)

Were you able to test `arm64` on Azure @codgician ?
