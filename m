From: "yogitutor" <yogitutor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot sign in to Slack
Date: Mon, 27 Jul 2026 00:07:03 +0000
Message-ID: <301893.c5086046588@nixpkgs.nixlore.dev>
In-Reply-To: <301893@nixpkgs.nixlore.dev>
References: <301893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301893#issuecomment-5086046588
X-GitHub-Login: yogitutor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Root cause: Slack requests `Slack.desktop` (capital S) but the package ships `slack.desktop`

While debugging this on NixOS 26.05 (GNOME 49 / Wayland, `slack-4.48.100`, Electron 40.6.0) I traced the actual cause of the `warn: Failed to install protocol handler for slack:// links` message in `~/.config/Slack/logs/default/browser.log`.

I shimmed `xdg-settings` on `PATH` to log what Slack invokes at startup:

```
ARGS: set default-url-scheme-handler slack Slack.desktop
rc=2
```

Slack asks for **`Slack.desktop`** (capitalised, derived from its productName), but the `.deb` — and therefore the nixpkgs package — installs **`share/applications/slack.desktop`** (lowercase). `xdg-settings` exits 2, so self-registration fails silently on every launch.

Verified directly:

```console
$ xdg-settings set default-url-scheme-handler slack slack.desktop ; echo $?
0
$ xdg-settings set default-url-scheme-handler slack Slack.desktop ; echo $?
2
```

Note this is **not** the `CHROME_DESKTOP` issue one might expect. I tested launching with `CHROME_DESKTOP=slack.desktop` set and Slack still passes `Slack.desktop`, so that env var does not override the name here.

### Why this explains the reports in this thread

Because self-registration can never succeed, nothing ever populates `mimeapps.list` on its own. That matches the diagnosis already in this thread, but the mechanism is the filename case mismatch rather than `update-desktop-database` simply not running.

This also explains the split in reports:

- **NixOS** users are masked from it — the module writes `x-scheme-handler/slack=slack.desktop` into `/etc/xdg/mimeapps.list` declaratively, so the handler resolves regardless.
- **Non-NixOS nix / home-manager / `nix profile install`** users get no such file, and since Slack cannot register itself, `slack://` never resolves and browser sign-in dead-ends.

On my machine, with the declarative association in place, the handler works end to end despite the warning — firing `xdg-open "slack://open?team=..."` at a running instance produces `app.second-instance` → `Received deep link protocol activation` → `HANDLE_DEEP_LINK` → `FOCUS_WINDOW`. So the warning is cosmetic *on NixOS* but fatal without the declarative entry.

### Implication

Since the official `.deb` also ships the lowercase name, this looks like an upstream Slack defect that reproduces on Debian/Ubuntu too, not something nixpkgs introduces. A downstream workaround would be to additionally install a `Slack.desktop` symlink so self-registration succeeds, though that would likely produce a duplicate entry in the application grid — so the declarative `xdg.mime.defaultApplications` workaround already mentioned here may remain preferable until upstream fixes the casing.
