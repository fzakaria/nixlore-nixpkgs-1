From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin, firefox-devedition-bin: remove
Date: Thu, 19 Jun 2025 11:46:12 +0000
Message-ID: <414510.rc2156804892@nixpkgs.nixlore.dev>
In-Reply-To: <414510.rc2155002272@nixpkgs.nixlore.dev>
References: <414510@nixpkgs.nixlore.dev> <414510.rc2155002272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414510#discussion_r2156804892
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -14,7 +14,6 @@
>    pciutils,
>    pipewire,
>    adwaita-icon-theme,
> -  channel,

We need a better abstraction that benefits both `nixpkgs` and `nixpkgs-mozilla`. The `channel` parameter is too hacky and should be designed not only for `nixpkgs-mozilla` but also for future Gecko-based binary browsers.

The `channel` parameter was referred by three variables:

- `binaryName`
- `pname`
- `baseUrl`

From a quick review of `nixpkgs-mozilla`, I found that `url` is overridden directly and `baseUrl` is unused. `pname` can be overridden in the same manner, which would be more straightforward, robust, and generic. This leaves `binaryName` as the sole remaining dependency on `channel`. We can address this by making `binaryName` a parameter of the function, with a default value of `"firefox"`.

Additionally, provided someone else maintains them, I wouldn't strongly object to `firefox-beta-bin` or `firefox-devedition-bin` in `nixpkgs`. I just wouldn't say I actively hope for Mozilla developers to maintain them in `nixpkgs`.
