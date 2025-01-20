From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pywalfox-native: `pywalfox install` fails
Date: Mon, 20 Jan 2025 18:32:04 +0000
Message-ID: <281377.c2603045313@nixpkgs.nixlore.dev>
In-Reply-To: <281377@nixpkgs.nixlore.dev>
References: <281377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281377#issuecomment-2603045313
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there!

Interesting to see it works for you, I reverted all of my overlays and returned back to the latest nixpkgs version 2.7.4. I ran `pywalfox --browser librewolf install` which returned successful:

```
Using executable path: /nix/store/djix9cnscraack2iawpindz9lfj27mdy-pywalfox-native-2.7.4/bin/pywalfox
Copied manifest to: /home/faaris/.librewolf/native-messaging-hosts/pywalfox.json
Set executable path in manifest to: /nix/store/djix9cnscraack2iawpindz9lfj27mdy-pywalfox-native-2.7.4/bin/pywalfox
```

My librewolf is configured in home manager like so:

```nix
    programs.librewolf = {
      enable = true;
      package = pkgs.librewolf.overrideAttrs (_old: {
        extraNativeMessagingHosts = with pkgs; [pywalfox-native];
      });
      languagePacks = [
        "en-GB"
        "en-US"
      ];
    };
```

However trying to use the pywalfox extension gives me this error: 

![Image](https://github.com/user-attachments/assets/bfe9c3e1-4656-4ff1-ac1e-fe7b63223650)

Is there an issue in my configurations?

AHH, wait, I didn't read your message fully. You talked about just doing `pywalfox install` without --browser? That... actually seemed to work haha. It's installed to .mozilla for some reason, but it seems to have worked actually. Thank you so much!!
