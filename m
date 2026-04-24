From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: work with firefox.nativeMessagingHosts
Date: Fri, 24 Apr 2026 12:30:05 +0000
Message-ID: <347350.c4313149990@nixpkgs.nixlore.dev>
In-Reply-To: <347350@nixpkgs.nixlore.dev>
References: <347350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347350#issuecomment-4313149990
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was closed, but actually the title of this issue is not satisfied yet.  `pkgs.bitwarden-desktop` does not appear to include a `com.8bit.bitwarden.json` file that could be picked up by `programs.firefox.nativeMessagingHosts`:
```
/nix/store/m841pysp6vb7iz6w7qfm4y78z04189yb-bitwarden-desktop-2026.2.1/
├── bin
│   └── bitwarden
├── libexec
│   └── desktop_proxy
├── opt
│   └── Bitwarden
│       ├── locales
│       │   ├── [*].pak
│       ├── resources
│       │   ├── app-update.yml
│       │   ├── app.asar
│       │   └── app.asar.unpacked
│       │       └── node_modules
│       │           └── @bitwarden
│       │               └── desktop-napi
│       │                   ├── desktop_napi.linux-x64-gnu.node
│       │                   └── index.js
│       └── resources.pak
└── share
    ├── applications
    │   └── bitwarden.desktop
    ├── icons
    │   └── hicolor
    │       ├── [*]
    │       │   └── apps
    │       │       └── bitwarden.png
    └── polkit-1
        └── actions
            └── com.bitwarden.Bitwarden.policy

31 directories, 71 files
```

https://github.com/NixOS/nixpkgs/pull/425477 only installed the `desktop_proxy` executable file that would be necessary for the `lib/mozilla/native-messaging-hosts/` integration to work, but does not install the JSON file necessary to use it with `programs.firefox.nativeMessagingHosts`.

Should this issue be reopened?

See-also: https://github.com/NixOS/nixpkgs/issues/371479#issuecomment-4425603198
