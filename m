From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Yewtube needs httpx less than 0.28
Date: Mon, 07 Apr 2025 14:15:04 +0000
Message-ID: <396811.c2783494452@nixpkgs.nixlore.dev>
In-Reply-To: <396811@nixpkgs.nixlore.dev>
References: <396811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396811#issuecomment-2783494452
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you actually meaning to apply this patch on `nixpkgs` side in the `youtube-search-python` package?

Yes, this will benefit other users of the package too. Save the patch in `pkgs/development/python-modules/youtube-search-python/fix-httpx-proxies.patch`, and add this to youtube-search-python's default.nix

```
patches = [
  # Update usage of deprecated and removed proxies argument.
  # https://github.com/encode/httpx/pull/2879
  # https://github.com/NixOS/nixpkgs/pull/396811
  ./fix-httpx-proxies.patch
];
```
