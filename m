From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 29 Feb 2024 09:57:20 +0000
Message-ID: <286522.c1970788213@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1970788213
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does `systemctl --user status plasma-kactivitymanagerd` output?

Now plasma 6 is working and `plasma-kactivitymanagerd` is active. I think it was window decorations problem, I use [material-decoration](https://github.com/Zren/material-decoration)
Now when I try to change window decorations on plasma 6, plasma-settings does a coredump :(
```
фев 29 12:46:29 sunderPC systemsettings[7944]: kf.coreaddons: The plugin "/nix/store/8ymiw0ixi3yi418qbhyja5fw938mk1v6-system-path/lib/qt-5.15.12/plugins/org.kde.kdecoration2/breezedecoration.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
фев 29 12:46:29 sunderPC systemsettings[7944]: kf.coreaddons: The plugin "/nix/store/8ymiw0ixi3yi418qbhyja5fw938mk1v6-system-path/lib/qt-5.15.12/plugins/org.kde.kdecoration2/materialdecoration.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
фев 29 12:46:29 sunderPC systemsettings[7944]: kf.coreaddons: The plugin "/nix/store/8ymiw0ixi3yi418qbhyja5fw938mk1v6-system-path/lib/qt-5.15.12/plugins/org.kde.kdecoration2/sierrabreezeenhanced.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
фев 29 12:46:29 sunderPC systemsettings[7944]: kf.coreaddons: "Could not load plugin from /nix/store/dd2ikwfxd8vqb369jdp9vlmbchbbhfb3-material-kwin-decoration-unstable-2023-01-15/lib/qt-5.15.12/plugins/org.kde.kdecoration2/materialdecoration.so: The plugin '/nix/store/dd2ikwfxd8vqb369jdp9vlmbchbbhfb3-material-kwin-decoration-unstable-2023-01-15/lib/qt-5.15.12/plugins/org.kde.kdecoration2/materialdecoration.so' uses incompatible Qt library. (5.15.0) [release]"
фев 29 12:46:29 sunderPC systemd-coredump[25609]: [🡕] Process 25489 (.systemsettings) of user 1000 dumped core.
```
I can set my previous settings and boot into plasma 6 again if you need more logs and `systemctl --user status plasma-kactivitymanagerd` output.
