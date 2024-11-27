From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: 0.62.0 -> 0.65.0
Date: Wed, 27 Nov 2024 02:34:29 +0000
Message-ID: <358832.r2463517325@nixpkgs.nixlore.dev>
In-Reply-To: <358832@nixpkgs.nixlore.dev>
References: <358832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358832#pullrequestreview-2463517325
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hijacking this PR to fix a small issue.

I just noticed that setting `AIDER_CHECK_UPDATE` through `preCheck` has no effect. The app still checks for an update if it's the very first time it's launched. To reproduce, `rm -rf $HOME/.aider` and then launch aider. It will check for updates.

To fix the issue, I found that this works great, but I don't know if it's the recommended way.

```nix
makeWrapperArgs = [
   "--set AIDER_CHECK_UPDATE false"
 ];
```
