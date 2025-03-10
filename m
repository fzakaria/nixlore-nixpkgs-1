From: "tennysontbardwell" <tennysontbardwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rstudioWrapper` Breaks On MacOS in `buildenv` unless it is alone
Date: Mon, 10 Mar 2025 22:11:33 +0000
Message-ID: <388770.c2711962382@nixpkgs.nixlore.dev>
In-Reply-To: <388770@nixpkgs.nixlore.dev>
References: <388770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388770#issuecomment-2711962382
X-GitHub-Login: tennysontbardwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this fixed it for me! Thank you!

Although, as @TomaSajt mentioned, I no longer get an app in `~/Home Manager Apps`. I personally don't mind much, but others might.[1]

I am now much more familiar with nix after chasing down the `recommendedPackages` list for my overlay (github search did not find it at first, and that threw me for a loop!)


[1]
I notice that all other apps seem to produce an artifact in `$out/Applications`. Perhaps that is relevant, perhaps not!

```
~/Applications/Home Manager Apps
$ ls -al
total 0
dr-xr-xr-x 12 root 384 Dec 31  1969 .
dr-xr-xr-x  3 root  96 Dec 31  1969 ..
lrwxr-xr-x  1 root  84 Dec 31  1969 Audacity.app -> /nix/store/brw45x51v23rn06z702dbf7axn6bf36l-audacity-3.7.1/Applications/Audacity.app
lrwxr-xr-x  1 root  77 Dec 31  1969 Emacs.app -> /nix/store/4ppinmks1fhxfh4byjr97j08b3gg75sl-emacs-30.1/Applications/Emacs.app
lrwxr-xr-x  1 root  84 Dec 31  1969 Firefox.app -> /nix/store/51wcpmzv9hyk5xd7rdqfg910cx6wbms2-firefox-135.0.1/Applications/Firefox.app
lrwxr-xr-x  1 root  86 Dec 31  1969 KeePassXC.app -> /nix/store/m01g39yzf7njgs2fllprd3z8km6za71f-keepassxc-2.7.9/Applications/KeePassXC.app
lrwxr-xr-x  1 root  88 Dec 31  1969 LibreWolf.app -> /nix/store/yq6yxcpf7646lx7kgyfqs3ikj4iswfyy-librewolf-135.0-1/Applications/LibreWolf.app
lrwxr-xr-x  1 root  74 Dec 31  1969 UTM.app -> /nix/store/m3n2lbxskryhxz9s4ijp97r8ylvy1c4z-utm-4.6.4/Applications/UTM.app
lrwxr-xr-x  1 root  85 Dec 31  1969 VLC.app -> /nix/store/h9zfd7j7kgr8w88vdmd79s7a67n6zgsl-vlc-bin-arm64-3.0.21/Applications/VLC.app
lrwxr-xr-x  1 root  81 Dec 31  1969 Zotero.app -> /nix/store/rzddlw146fsggnv70bpmrj0jygwaw3vm-zotero-7.0.11/Applications/Zotero.app
lrwxr-xr-x  1 root  88 Dec 31  1969 mpv.app -> /nix/store/dzyjqqm3gj3yz6k649k42p1xhj5b2d4b-mpv-with-scripts-0.39.0/Applications/mpv.app
lrwxr-xr-x  1 root 100 Dec 31  1969 sioyek.app -> /nix/store/gbzzxlmivnsy0vy613mfdqap9av2k05s-sioyek-2.0.0-unstable-2025-02-20/Applications/sioyek.app
```
