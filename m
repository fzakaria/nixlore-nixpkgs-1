From: "complexspaces" <complexspaces@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Wed, 10 Sep 2025 22:39:59 +0000
Message-ID: <422792.c3276755422@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3276755422
X-GitHub-Login: complexspaces
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're still looking at this one, but our current investigation seems to point at a Chromium (or lower)-level interaction with the GPU. The problem of making a window appear when expected is reproducible for us even in `electron-fiddle` using Electron 37.3.0, but in Electron 38 it _seems_ to have been fixed in one of our system configurations that can reproduce this (non-NixOS). 1Password is currently using Electron 37, for reference.

If anyone here who has run into the issue is curious enough to try something out for additional data points: You can use [this GitHub gist](https://gist.github.com/mitchchn/b39cabef3fca429d264baeb4a5a4f6ea) in [electron-fiddle](https://www.electronjs.org/fiddle), which is packaged in `nixpkgs` as well. We're curious if switching to Electron 38.x.x in the fiddle environment resolves it on other systems too. The window should show right away in 38 but should never appear in 37 (like with the CLI integration).
