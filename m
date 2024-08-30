From: "khankul" <khankul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nekoray: sing-box TUN doesn't work
Date: Fri, 30 Aug 2024 07:51:46 +0000
Message-ID: <337578.c2320390415@nixpkgs.nixlore.dev>
In-Reply-To: <337578@nixpkgs.nixlore.dev>
References: <337578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337578#issuecomment-2320390415
X-GitHub-Login: khankul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how, since it's already installed and is used when nekoray prompts for a password to activate TUN.
On that note, I remember that on Arch, nekoray grants itself capabilities/permissions/etc when you enter the password for the first time and doesn't ask for it when starting TUN later. I've tried to recreate this behavior with NixOS security wrappers, but nekoray doesn't let itself run with setuid 0. Setting capabilities also doesn't seem to work:
```
  security.wrappers = {
    nekobox_core = {
      owner = "root";
      group = "root";
      source = "${pkgs.nekoray.nekobox-core}/bin/nekobox_core";
      capabilities = "cap_net_admin=ep";
    };
  };
```
After rebuilding:
```
[user@nixos:~]$ sudo getcap /nix/store/b3ddwiwaz46i28xjs1a7izpfbl1884q5-nekobox-core-3.26/bin/nekobox_core 
(no output)
[user@nixos:~]$ 
```
