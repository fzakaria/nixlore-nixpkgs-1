From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Fri, 29 Aug 2025 15:55:17 +0000
Message-ID: <422792.c3237507487@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3237507487
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing again today, by rebuilding my config pointing my `nixpkgs-master` overlay to this PR rebased on latest master and rebooting:

```bash
printenv | grep OZONE
NIXOS_OZONE_WL=1
```

Hyprland reports: 
```json
{
    ...
    "class": "1Password",
    "title": "Austin Horstman — All Items — 1Password",
    "initialClass": "1Password",
    "initialTitle": "1Password",
    "pid": 4197,
    "xwayland": false,
    ...
  },
```

Launching with changes (verified with `cat $(which 1password)`):
```bash
exec "/nix/store/drp1mz39n3xnlq1zg0yibvxnfmld3jan-1password-8.11.8/share/1password/1password"  ${NIXOS_OZONE_WL:+--ozone-platform-hint=auto} "$@"
```

Seems to work fine today. I am able to copy and paste in and out of 1password GUI and can verify by explicitly calling `wl-paste` and seeing what I copied.
