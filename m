From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Mon, 04 Mar 2024 20:58:39 +0000
Message-ID: <278108.c1977443852@nixpkgs.nixlore.dev>
In-Reply-To: <278108@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#issuecomment-1977443852
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a-n-n-a-l-e-e , I have updated Lunacy to the latest version. Seems the upstream devs did quite a few changes, now the packaging is slightly easier.

However, I still had to use `makeWrapper` because the binary would fail at runtime because it could not find `libSkiaSharp.so` (which we don't have packaged somewhere, but it is provided in the same directory as the executable). So I added the `lib` directory to `LD_LIBRARY_PATH`. Is there any cleaner way to implement this? Maybe by changing the directory structure?

Here's the current tree of `result`:

```
result
├── bin
│   └── lunacy
├── lib
│   └── lunacy
│       ├── Assets
│       │   ├── FileIcon.ico
│       │   ├── Images
│       │   │   └── PatternFills
│       │   │       ├── 049b677d19d023f2dff1acee081f093c781008e3.png
│       │   │       ├── 578dc6ec6ee8247afddacd73b4ec8bbc8edfd8f5.png
│       │   │       ├── 5dd3b2fc9c49af1dbc48c5355bb7000c15ce78cf.png
│       │   │       ├── 88f02b6772be16df3dce5d8d2f227bc83f457532.png
│       │   │       ├── 8fbd768bfbabe02ebe079ab7a09a519fc6bd2bb2.png
│       │   │       └── dc490d9f18a6a859fd6da7b5ec02529909e55db2.png
│       │   ├── Localization.json
│       │   ├── LunacyLogo.png
│       │   ├── PreCache
│       │   │   ├── icons.categories.data
│       │   │   ├── icons.categories.index
│       │   │   ├── icons.data
│       │   │   └── icons.index
│       │   └── Prototyping
│       │       ├── Cloud
│       │       │   ├── menuLeft.html
│       │       │   ├── menuRight.html
│       │       │   └── script.js
│       │       ├── index.html
│       │       ├── Local
│       │       │   ├── menuLeft.html
│       │       │   ├── menuRight.html
│       │       │   └── script.js
│       │       ├── script.js
│       │       ├── Shared
│       │       │   ├── menuLeft.html
│       │       │   ├── menuRight.html
│       │       │   └── script.js
│       │       └── style.css
│       ├── Components
│       │   ├── Address.ldb
│       │   ├── Article.ldb
│       │   ├── Avatars.ldb
│       │   ├── Business.ldb
│       │   ├── Components
│       │   │   └── Default.sketch
│       │   ├── Information
│       │   │   ├── Tutorial.free
│       │   │   └── WhatsNew.free
│       │   ├── Person.ldb
│       │   ├── Technology.ldb
│       │   └── UIKits
│       │       ├── Apple iOS.sketch
│       │       ├── Apple macOS.sketch
│       │       ├── Apple watchOS.sketch
│       │       ├── Google Material.sketch
│       │       ├── Microsoft Web Fluent.sketch
│       │       └── Microsoft Windows Fluent.sketch
│       ├── libe_sqlite3.so
│       ├── libglfw.so.3.3
│       ├── libHarfBuzzSharp.so
│       ├── libSkiaSharp.so
│       └── Lunacy
└── share
    ├── applications
    │   └── lunacy.desktop
    ├── icons
    │   └── hicolor
    │       ├── 192x192
    │       │   └── apps
    │       │       └── lunacy.png
    │       └── scalable
    │           └── mimetypes
    │               └── zip-sketch.svg
    └── mime
        └── packages
```
