From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pywalfox-native: `pywalfox install` fails
Date: Thu, 06 Feb 2025 18:43:44 +0000
Message-ID: <281377.c2640714966@nixpkgs.nixlore.dev>
In-Reply-To: <281377@nixpkgs.nixlore.dev>
References: <281377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281377#issuecomment-2640714966
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fxzzi No problem! Apologies for the late reply I was a bit more busy with work lately unfortunately. Anyway, glad it worked and I also played around with a completely blank VM with just a basic librewolf setup + with your snippet included as well. A few points regarding that

1. This line is not needed since we are running the `pywalfox install` manually and it could even potentially inhibit how it currently works. I could automate this such that we wouldn't need to run the `pywalfox install` at all, but that would require a separate NixOS/HM module for pywalfox, which I am not sure how useful it would be aside from just this single purpose.
```nix
      package = pkgs.librewolf.overrideAttrs (_old: {
        extraNativeMessagingHosts = with pkgs; [pywalfox-native];
      });
```
2. No matter what configuration I tried, `pywalfox install --browser librewolf` didn't work. This explains why it worked previously on my machine, it was reading the `.mozilla/native-messaging-hosts/pywalfox.json` file from within my firefox config. 
3. If a fallback `.mozilla/native-messaging-hosts/pywalfox.json` is present, pywalfox works as expected in librewolf.

This is definitely a strange behaviour, since the `pywalfox.json` points to the same executable. Even the rec diff between our main version and the upstream custom pypi patch that I included doesn't really indicate why this might be happening.

 I recommend using the `.mozilla/native-messaging-hosts/pywalfox.json` file for the time being and I guess if there are going to be more people running pywalfox + librewolf on nix I might look deeper into debugging this issue.
