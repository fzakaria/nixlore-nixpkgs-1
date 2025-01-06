From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve the default Firefox installation in Gnome ISO to ease nixos new users.
Date: Mon, 06 Jan 2025 08:46:25 +0000
Message-ID: <300577.c2572596035@nixpkgs.nixlore.dev>
In-Reply-To: <300577@nixpkgs.nixlore.dev>
References: <300577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300577#issuecomment-2572596035
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. If when installing the Gnome ISO with wayland, Firefox is installed like
```
programs = {
    firefox = {
      enable = true;
      package = pkgs.firefox;
      wrapperConfig.pipewireSupport = true;
      nativeMessagingHosts.packages = with pkgs; [
        browserpass
        gnomeExtensions.gsconnect
      ];
    };
  };

```
to make Firefox just work out of the box in Gnome environment (compatible with its extensions) and Wayland, then, I'd say this issue could be closed, otherwise, it means it isn't ready for users to just use it and some work might be still needed.
