From: "complexspaces" <complexspaces@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Mon, 07 Jul 2025 18:12:19 +0000
Message-ID: <422792.c3046113996@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3046113996
X-GitHub-Login: complexspaces
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Copy from 1Password, paste into [...]: ❌ does not work
> Copy from some other app (Ghostty, Firefox); paste into 1Password: ✔️ works.
...
>  But pasting into 1P works as reported, without any drama in the logs.

This matches my understanding of the intended behavior. I probably could have been clearer in my previous message as well. Copying goes through `arboard` exclusively but pasting is more feature-dependent:
- Pasting through the context menu/window shortcuts as end-user interactions will use Electron/Chromium's clipboard handling (which works in GNOME/mutter because it uses the "standard" APIs available when the focused window is receiving interaction events).
- Pasting through features like the new SSH key item's `Paste Key from Clipboard` button, and most other "programmatic" cases, will use `arboard`'s `get_text`.
