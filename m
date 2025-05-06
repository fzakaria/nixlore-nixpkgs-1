From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Date: Tue, 06 May 2025 12:08:48 +0000
Message-ID: <271461.c2854336745@nixpkgs.nixlore.dev>
In-Reply-To: <271461@nixpkgs.nixlore.dev>
References: <271461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271461#issuecomment-2854336745
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is worth noting that IME works with `NIXOS_OZONE_WL` on

It's been a year and a half now, things have changed massively since my original comment.

`NIXOS_OZONE_WL=1` will now work for wayland IME input, but since basically nobody (mir and weston) support text input v1, the additional flag `--wayland-text-input-version=3` must be passed.

i.e. if you have the ozone wl envvar set, you can run `code --wayland-text-input-version=3`, and IME input will work in just about any compositor (except some few stragglers as mentioned in https://wayland.app/protocols/text-input-unstable-v3).


> though running `code` from terminal still gives
> 
> ```
> ➜  ~ code                                             
> Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
> Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
> Warning: 'enable-wayland-ime' is not in the list of known options, but still passed to Electron/Chromium.
> ```

As mentioned that is (for now) expected and you will just have to ignore those.
