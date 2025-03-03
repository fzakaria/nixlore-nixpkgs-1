From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bs-manager: Launches plain white window on unstable
Date: Mon, 03 Mar 2025 18:55:27 +0000
Message-ID: <386591.c2695279806@nixpkgs.nixlore.dev>
In-Reply-To: <386591@nixpkgs.nixlore.dev>
References: <386591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386591#issuecomment-2695279806
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I found the actual issue:

The logic behind electron determining if it's part of a packaged project or just standalone electron is by checking if its own filename is `electron` or `electron.exe`.

See: https://github.com/electron/electron/blob/64158114aa2ac23433ad121263ff1e179c02cdca/shell/browser/api/electron_api_app.cc#L892-L907

Before my PR, due to how it was wrapped, it was called `.electron-wrapped`, so it thought it was part of an already packaged app, so it was looking for the preload.js script in the correct location.

After my PR, the `electron` binary was actually called `electron`, so it thought it was just standalone electron, which made it look for the `preload.js` script in the wrong place.

The easy fix is just to add `--set ELECTRON_FORCE_IS_PACKAGED 1` to the wrapper of `bs-manager` 

I'll revert my revert while also fixing this issue.
