From: "antipatico" <antipatico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balatro: init at 1.0.1n, lovely-injector: init at 0.6.0
Date: Wed, 04 Sep 2024 17:06:08 +0000
Message-ID: <338610.c2329579573@nixpkgs.nixlore.dev>
In-Reply-To: <338610@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610#issuecomment-2329579573
X-GitHub-Login: antipatico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant To test this, you need to retrieve the latest Balatro `exe` from Steam Depots. You can either download the game through steam and get the Balatro.exe  or use something like [DepotDownloader](https://github.com/SteamRE/DepotDownloader) (which is available through *nixpkgs*) and [SteamDB](https://steamdb.info/) to download the latest stable windows version, which will contain the Balatro.exe file.

As of today, the latest version (the one supported by this PR) is version 1.0.1g, which has a `Balatro.exe` having sha256sum `5fbb7f4f79642e70f37b09669311e375e3c7fe1970a1a721b967e8502e27b5dd ` and with ManifestID **[5025843405039043837](https://steamdb.info/depot/2379781/history/?changeid=M:5025843405039043837)**:
```
DepotDownloader -app 2379780 -depot 2379781 -manifest 5025843405039043837 -username YOURSTEAMUSERNAME
```


Once the exe has been retrieved, rename it according to the naming convention (E.G. `Balatro-1.0.1g.exe`) and then add it to your nix-store:
```
nix-store --add-fixed sha256 Balatro-1.0.1g.exe
```

Then, you can switch to your system and you should have Balatro installed. You can run it with `balatro` or through your DE thanks to the desktop file.

To test mods (if you enabled them), you drop your mods under the `~/.config/Balatro/Mods` folder. The easiest way to check if it works, is to install the latest alpha version of [Steammodded](https://github.com/Steamopollys/Steamodded) and run the game through the terminal. You will see both in the terminal and the game window the Steammodded being loaded and then you should see a purple `Mods` button in your game.

I will go through the suggested changes and push an update ASAP.
