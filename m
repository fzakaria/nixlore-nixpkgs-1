From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Sun, 29 Dec 2024 02:49:26 +0000
Message-ID: <359365.c2564593279@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2564593279
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/user-attachments/assets/c4a2d210-053b-460d-9e95-86f05b84a4ed
>
>
>
> It boots and works on my own config. I had some hiccups because `make-disk-image.nix` copied one `nixpkgs` over and exhausted all the inodes. [1] Running `nix store optimise` helps.
>
>
>
> https://github.com/user-attachments/assets/469e2dcb-a2b8-4d36-80a5-fa48205c348c
>
>
>
> But then I can't get Accelerated Networking working even after `modprobe` and messing with the NIC. I am on a F1s instance which should support that, I think.
>
>
>
> [1]: https://github.com/NixOS/nixpkgs/blob/5c8bd29086eb55b09880d9a71f6b2e554f3e21f8/nixos/lib/make-disk-image.nix#L309

Accelerated networking needs to be enabled in network interface configuration on Azure portal:

![image](https://github.com/user-attachments/assets/10e62071-449c-4f38-b51a-82f9830de7c9)

Thank you for taking your time testing this change!
