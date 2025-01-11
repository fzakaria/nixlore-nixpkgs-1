From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to add SSH key password into gnome-keyring
Date: Sat, 11 Jan 2025 00:37:28 +0000
Message-ID: <372802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372802
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build a gnome setup and I noticed that I cannot use ssh-add to add password for my SSH key into gnome-keyring.

I have the following options set:
```
  programs.ssh = {
    startAgent = false;
    enableAskPassword = true;
  };
  security.pam = {
    services = {
      gdm.enableGnomeKeyring = true;
    };
  };
  services.gnome = {
    gnome-keyring.enable = true;
  };
```
When I run `ssh-add < /dev/null`, I'm getting a full-screen Gnome dialog which asks me if it's ok to suppress hotkeys and then I'm getting a seahorse window:

![image](https://github.com/user-attachments/assets/e93f79fe-8d9a-47f1-abeb-1ebc010b23e7)

When I enter the password, it is not being saved into gnome keyring.

From what I can remember from my previous Gnome experience, the following dialog should appear instead, but it doesn't:

![image](https://github.com/user-attachments/assets/22d492b2-40c0-4858-8f67-ccd047653164)

When I run a git command, the correct dialog appears and the key can be saved. O_o

Is it a known bug?

My config: https://github.com/pshirshov/nix-gnome-lean

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372802
