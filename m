From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron: Add libnotify, pipewire, and several other runtime dependencies to RPATH; fixes desktop notifications and screenshare
Date: Mon, 15 Apr 2024 22:13:23 +0000
Message-ID: <303590.c2057900953@nixpkgs.nixlore.dev>
In-Reply-To: <303590@nixpkgs.nixlore.dev>
References: <303590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303590#issuecomment-2057900953
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non exhaustive list of package I found from the root of this repo with this command:
```
grep -R --files-with-matches electron pkgs | xargs grep LD_LIBRARY_PATH
```

- `vesktop`
- `tidal-hifi`
- `webcord`
- `jitsi-meet-electron`
- `teams-for-linux`
- `signal-desktop`

Would this `rpath` fix only work for packages using nixpkgs source-built `electron` or also with packages that ship with it's own bundled `electron` version, like `signal-desktop`?
