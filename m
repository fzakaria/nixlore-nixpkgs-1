From: "erolm-a" <erolm-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Mon, 16 Mar 2026 08:11:36 +0000
Message-ID: <363068.c4065838604@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-4065838604
X-GitHub-Login: erolm-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deduplicating does not help the cause (at least, for me).

In my environment very few variables are repeated, no blowup happens, and yet using *any* QML-based app (which is almost the entirety of plasma, or the Bismuth script etc.) causes may calls to stat(). The suggested hacks (https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-3694376547 and https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-3741634437) to put all libraries in `XDG_DATA_DIRS` work but to some extent, depending on where the xdgdata derivation ends up in the search path (and often does not contain the app's own libraries, of course). And won't help with QML, as another variable is used (`NIXPKGS_QT6_QML_IMPORT_PATH` I believe). For example, the lag when opening the mixer tray has got down from 2s to 1s, but on traditional FHS-compliant systems it should be way less than 1s. If the laptop battery goes to 10%, the lag can get up to 3s. If the system changes theme (which it does from dark to light and vice versa 2 times a day) it freezes for 5s.

This is so bad on laptops (ironically following KDE's powerdevil policies) I have decided to completely switch away from KDE, which is a shame because I love the project.

Besides, I don't think it's a good architectural decision to rely on a FS cache to tell you whether a file exists or not. First, because it requires a syscall anyway (which eats user time), and secondly because it is a leaky abstraction that is not even always true. And clearly, Qt's `QFileInfo` cache is not working as intended.

That being said: I personally think this is an issue with Qt's design (and yes I have read https://github.com/NixOS/nixpkgs/issues/86369 ). I don't really have a solution that would work well with nixos, but only some ideas:

- patch Qt so that for specific classes of searches (e.g. themes) it will start looking for specific environment variables containing theme/icon derivations first
- secondly, always favor its own absolute folder first
