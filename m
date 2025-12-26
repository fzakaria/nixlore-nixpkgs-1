From: "AndreiCravtov" <AndreiCravtov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Fri, 26 Dec 2025 20:13:19 +0000
Message-ID: <274129.c3693316870@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-3693316870
X-GitHub-Login: AndreiCravtov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I MAY have found [the culprit](https://discourse.gnome.org/t/access-to-repository-configuration-from-language-bindings-with-girepository-3-0/31257/2) while fixing [ANOTHER extension](https://github.com/AstraExt/astra-monitor).

I needed to patch the GTop path and [just as the guide suggests](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package) and [just as existing code has it](https://github.com/NixOS/nixpkgs/blob/e981466fbb08e6231a1377539ff17fbba3270fda/pkgs/by-name/gn/gnome-shell-extensions/fix_gtop.patch) I did the following lines:
```js
import GIRepository from "gi://GIRepository";
GIRepository.Repository.prepend_search_path('@gtop_path@');
```
However I got the error:
```js
The settings of extension monitor@astraext.github.io had an error:

TypeError: (intermediate value).Repository.prepend_search_path is not a function

Stack trace:
  @file:///etc/profiles/per-user/royalguard/share/gnome-shell/extensions/monitor@astraext.github.io/src/utils/utils.js:28:25
  _init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:263:34 
```
And as [this post suggests](https://discourse.gnome.org/t/access-to-repository-configuration-from-language-bindings-with-girepository-3-0/31257/2) in GNOME 49 "The methods are no longer static":
```js
import GIRepository from 'gi://GIRepository?version=3.0';

const repo = GIRepository.Repository.dup_default();
repo.prepend_search_path(`${libdir}/gnome-shell/`);
repo.prepend_library_path(`${libdir}/gnome-shell/`);
```
So this MAY?? be the culprit? If other extensions are patching like this too - it may not work and silently fail (if they try-catch-throwaway) ?? Not sure
