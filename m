From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxhexeditor: No GSettings schemas are installed on the system
Date: Sat, 12 Apr 2025 20:30:20 +0000
Message-ID: <397600.c2799028490@nixpkgs.nixlore.dev>
In-Reply-To: <397600@nixpkgs.nixlore.dev>
References: <397600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397600#issuecomment-2799028490
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `wrapGAppsHook4` results in another coredump: `Settings schema 'org.gtk.Settings.FileChooser' is not installed`
`wrapGAppsHook3` is fine on *my* plasma5 system.

Since `wxHexEditor` has `wxGTK32` as nativeBuildInput I'd assume that `wrapGAppsHook3` is unconditionally needed. A bit of search gives:

```
  wrapGAppsHook3 = wrapGAppsNoGuiHook.override {
    isGraphical = true;
  };

  wrapGAppsHook4 = wrapGAppsNoGuiHook.override {
    isGraphical = true;
    gtk3 = __splicedPackages.gtk4;
  };

  wrapGAppsHook = wrapGAppsHook3;
```

PR is: https://github.com/NixOS/nixpkgs/pull/398212
