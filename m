From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Wed, 15 Jan 2025 10:11:10 +0000
Message-ID: <363068.c2592216955@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-2592216955
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been investigating for a couple of days, and although it's far from perfect, here's what I found.
I have very little experience with the C/C++ ecosystem and could be wrong. So, if you have any mismentions, please send feedback.

For investigation, I got the following results via `catch syscall openall/access` command in `gdb`.

Qt side:
- On Every `QFactoryLoader::update`, a fs syscall is made.
- Every time single plugin is loaded, all directories are traversed. (`QPlatformThemeFactory::create -> QLibraryPrivate::loadPlugin`)
- `QTranslator` loads all of language(of all kde programs), although the application does not related.

KDE side:
- Bunch of access call of icons from here: 
https://github.com/KDE/kiconthemes/blob/42e40aca1eed2db51114f1d7dd2689989a56851c/src/kicontheme.cpp#L361-L365

Other things:
- `libglvnd` access every directories for library searching.
- When loading fonts, bunch of fs syscall called. (Called by `QFontconfigDatabase::populateFontDatabase`)

To conclude, I don't know what I can do on Nix related work to fix the Qt-specific issue out of box. 

I wonder if there is something like directory caching in Qt library[1]. There were cases where there was no directory above level 2, but it was searched.

[1]: It has, but i don't think that thing works well, maybe it's only file hit caching? https://doc.qt.io/qt-6/qfileinfo.html#performance-considerations
