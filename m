From: "cnnrro" <cnnrro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: RuntimeError: CUDA unknown error
Date: Thu, 07 Dec 2023 06:55:38 +0000
Message-ID: <272413.c1844778154@nixpkgs.nixlore.dev>
In-Reply-To: <272413@nixpkgs.nixlore.dev>
References: <272413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272413#issuecomment-1844778154
X-GitHub-Login: cnnrro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems kernel module `nvidia_uvm` was no longer being loaded after the OS upgrade. I was able to resolve the issue with `sudo modprobe nvidia_uvm` or adding the following to my system configuration:

```nix
  boot.kernelModules = [ "nvidia_uvm" ];
```
