From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-workspace: plasma-kcminit-phase1 fails
Date: Sat, 15 Mar 2025 17:09:16 +0000
Message-ID: <390179.c2726790729@nixpkgs.nixlore.dev>
In-Reply-To: <390179@nixpkgs.nixlore.dev>
References: <390179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390179#issuecomment-2726790729
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on a clean NixOS VM with a basic configuration:
```
{
  virtualisation.vmVariant.virtualisation = {
    cores = 8;
    memorySize = 8192;
  };
  users.users.nixosvmtest.password = "test";
  users.users.nixosvmtest.isNormalUser = true;
  services.displayManager.sddm = {
    enable = true;
  };
  services.desktopManager.plasma6.enable = true;
}
```
