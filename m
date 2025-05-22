From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Thu, 22 May 2025 15:25:02 +0000
Message-ID: <408387.c2901657092@nixpkgs.nixlore.dev>
In-Reply-To: <408387@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#issuecomment-2901657092
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@programmerlexi I'd note that efi files placed in by limine.additionalFiles option should be signed as well.

https://github.com/NixOS/nixpkgs/blob/de6905ee3749082bb256ddbc30010b79c489f5c6/nixos/modules/system/boot/loader/limine/limine.nix#L95-L106


Perhaps something like this:

```
{
  "efi/memtest86/memtest86.efi" = {
    source = "''${pkgs.memtest86-efi}/BOOTX64.efi";
    sign = true;
  };
} 
```
