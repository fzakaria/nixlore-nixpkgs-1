From: "noah-thor" <noah-thor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add rememberLastChoice option.
Date: Sat, 15 Feb 2025 19:27:16 +0000
Message-ID: <286672.c2661057117@nixpkgs.nixlore.dev>
In-Reply-To: <286672@nixpkgs.nixlore.dev>
References: <286672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286672#issuecomment-2661057117
X-GitHub-Login: noah-thor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can fix merge conflicts if there is traction to actually merge. In the past I did this, but it felt like wasted work to keep it merge conflict free until it got official review/approval. 

@luxus I have just been using the same approach but directly in my nix config meanwhile
```
boot.loader.systemd-boot.extraInstallCommands = ''
    ${pkgs.gnused}/bin/sed -i 's/default nixos-generation-[0-9][0-9].conf/default @saved/g' /boot/loader/loader.conf
'';
boot.loader.efi.canTouchEfiVariables = true;
```
