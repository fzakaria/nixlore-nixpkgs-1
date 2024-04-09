From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Tue, 09 Apr 2024 14:08:25 +0000
Message-ID: <281710.c2045273758@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-2045273758
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We agree that it is still not working with the Nixpkgs version of firefox right? I don't have firefox anywhere else in my config than with `programs.firefox.enable = true` and the workaround cited above (having `native-messaging-hosts` in `~/.mozilla`) was necessary for me to get tridactyl to work. My conf: https://github.com/sweenu/nixfiles/blob/a78162c886394736cd9d9089b2719229d51489c3/profiles/graphical/firefox/default.nix

It has been working for me since I moved to the home-manager module like this:

```
    firefox = {
      enable = true;
      nativeMessagingHosts = [ pkgs.tridactyl-native ];
    };

```

I'm not sure if the NixOS module would work just as well, I'm just personally managing things mostly via home-manager.

Were you missing the       `nativeMessagingHosts = [ pkgs.tridactyl-native ];` part?
