From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve the default Firefox installation in Gnome ISO to ease nixos new users.
Date: Sun, 31 Mar 2024 23:07:33 +0000
Message-ID: <300577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300577
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After a fresh install of nixos thanks to the gnome ISO, Firefox is installed by default like that
```
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.username = {
    isNormalUser = true;
    description = "Username";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      firefox
    #  thunderbird
    ];
  };
```
Whereas in nixos wiki it is written it should be installed "in your system or [Home Manager](https://nixos.wiki/wiki/Home_Manager) configuration" like that : 

`programs.firefox.enable = true`

and if I may, I would suggest to install it by default (in Gnome ISO at least, I don't know for KDE) like that : 

 ```
 programs.firefox = {
    enable = true;
    package = pkgs.firefox;
    nativeMessagingHosts.packages = with pkgs; [
      browserpass
    ];
  };
```

That would make it much easier for new user discovering nixos to see some similarity between the wiki and reality. And then, it makes it easy for one who would like to enable gsconnect for example. Currently, the user need to understand that the default installation is "wrong" and the wiki is correct and then move forward...

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300577
