From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "qq: change wrapGAppsHook to makeWrapper (#284788)"
Date: Sun, 31 Mar 2024 08:30:44 +0000
Message-ID: <300437.c2028600604@nixpkgs.nixlore.dev>
In-Reply-To: <300437@nixpkgs.nixlore.dev>
References: <300437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300437#issuecomment-2028600604
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had went through the original pr https://github.com/NixOS/nixpkgs/pull/284788, it looks like we should implement `gappsWrapperArgs` for `qq`. Better implement that as an option (default is empty), so that any user want custom args can override it and remain compatibility with `gtk` file chooser. 

We could try to imitate `electron-desktop`: https://github.com/NixOS/nixpkgs/blob/04e15baaadf09ff9043458d84459d51d94ea2501/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix#L160-L164
