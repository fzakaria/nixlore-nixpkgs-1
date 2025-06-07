From: "BaconCondensate" <BaconCondensate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: filen-desktop: Mount as network drive fails
Date: Sat, 07 Jun 2025 21:55:20 +0000
Message-ID: <412631.c2953140895@nixpkgs.nixlore.dev>
In-Reply-To: <412631@nixpkgs.nixlore.dev>
References: <412631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412631#issuecomment-2953140895
X-GitHub-Login: BaconCondensate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that running it as a standalone appimage (through appimage-run, snippets below) also doesn't work 
```
#Appimage integration with appimage-run
  boot.binfmt.registrations.appimage = {
    wrapInterpreterInShell = false;
    interpreter = "${pkgs.appimage-run}/bin/appimage-run";
    recognitionType = "magic";
    offset = 0;
    mask = ''\xff\xff\xff\xff\x00\x00\x00\x00\xff\xff\xff'';
    magicOrExtension = ''\x7fELF....AI\x02'';
  };

  environment.systemPackages = with pkgs; [
    appimage-run
    #gtk3-nocsd
  ];
```
