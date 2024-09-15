From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cisco Packet Tracer 8 install broken
Date: Sun, 15 Sep 2024 09:34:22 +0000
Message-ID: <291445.c2351494535@nixpkgs.nixlore.dev>
In-Reply-To: <291445@nixpkgs.nixlore.dev>
References: <291445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291445#issuecomment-2351494535
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR: Seems like only signed script modules give this error, perhaps we are missing a p12 library?

On a non-NixOS system (arch for example) all the script modules are loaded, it looks like this:

![2024-09-15_11-12](https://github.com/user-attachments/assets/29f47110-63b6-4fb3-ad4f-e280aa7ef406)


Editing a script module (for example Clear Terminal Agent since it's the smallest), removing the signature (click on Resign and Edit then Cancel then Yes for "Without selecting a valid .p12 file would remove signing for this script module. Do you want to continue?") and exporting this file, the new script module is ~1kb smaller. But more importantly, it can be loaded on NixOS:

![2024-09-15_11-18](https://github.com/user-attachments/assets/5236d658-9878-42aa-bcae-1911d14bb4d5)

(I have also changed the version string for the script module to make debugging a little easier)

I searched for pkcs nix packages, but only found p11 related packages, not p12. I tried just putting them into `buildInputs`, but it didn't help. Please anyone who is more experienced with crypto take a look at this.
