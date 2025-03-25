From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ed-odyssey-materials-helper: init at 2.156
Date: Tue, 25 Mar 2025 20:25:05 +0000
Message-ID: <389035.c2752432416@nixpkgs.nixlore.dev>
In-Reply-To: <389035@nixpkgs.nixlore.dev>
References: <389035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389035#issuecomment-2752432416
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just noticed something actually. This needs `desktop-file-utils` at runtime to register itself as a url handler for edomh:// type links. Without it fails to register itself properly.
> 
> I tested it with `desktop-file-utils` and that works nicely. So please add `desktop-file-utils` as a runtime dependency.

The problem is, that option in the settings creates a desktop file in your home dir, containing the full path to the non-wrapped executable, store path and all. That means after an update, the url handling would stop working.

The "proper" solution I think is to just add `mimeTypes = [ "x-scheme-handler/edomh" ];` to `makeDesktopItem` - of course then this option in the settings menu is useless/potentially bad as it overrides the desktop file in the package.

I'll see if it can be patched out.
