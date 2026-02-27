From: "gui-wf" <gui-wf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot sign in to Slack
Date: Fri, 27 Feb 2026 15:39:47 +0000
Message-ID: <301893.c3973617440@nixpkgs.nixlore.dev>
In-Reply-To: <301893@nixpkgs.nixlore.dev>
References: <301893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301893#issuecomment-3973617440
X-GitHub-Login: gui-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Root cause

The Slack `.desktop` file (extracted from the upstream `.deb`) already declares `MimeType=x-scheme-handler/slack;` correctly. The issue is that on NixOS, this alone isn't enough for GNOME/portals to resolve the `slack://` URL scheme handler.

NixOS runs `update-desktop-database` during system activation, which populates `mimeinfo.cache` with available handlers. However, GNOME's XDG portal requires an explicit **default** entry in `mimeapps.list` for URL scheme resolution - having the entry only in `mimeinfo.cache` is not sufficient.

For users who install via `nix profile install`, `update-desktop-database` never runs at all, so neither `mimeinfo.cache` nor `mimeapps.list` are populated.

## Workaround

### NixOS (`configuration.nix`)

```nix
xdg.mime.defaultApplications = {
  "x-scheme-handler/slack" = "slack.desktop";
};
```

### Home Manager

```nix
xdg.mimeApps = {
  enable = true;
  defaultApplications = {
    "x-scheme-handler/slack" = [ "slack.desktop" ];
  };
};
```

### Manual (`nix profile install` users)

```bash
xdg-mime default slack.desktop x-scheme-handler/slack
```

## Systemic fix

This affects any desktop app that relies on URL scheme handling for authentication or deep linking, not just Slack. I'm working on a fix to `nixos/modules/config/xdg/mime.nix` that auto-generates default associations for `x-scheme-handler/*` entries when there is a single registered handler. Will link the PR here once it's up.
