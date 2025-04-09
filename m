From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium/ungoogled-chromium: audio broken on 135.0.7049.52
Date: Wed, 09 Apr 2025 19:39:03 +0000
Message-ID: <397261.c2790812958@nixpkgs.nixlore.dev>
In-Reply-To: <397261@nixpkgs.nixlore.dev>
References: <397261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397261#issuecomment-2790812958
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there's already a new version merged in nixpkgs: [#397185](https://github.com/NixOS/nixpkgs/pull/397185) and [#397325](https://github.com/NixOS/nixpkgs/pull/397325) (google-chrome). You could try those.

No dice on f5951da0620a8bf6f419b7dc65defd13b6feabb9.

```
$ NIXPKGS_ALLOW_UNFREE=1 nix shell --impure 'github:nixos/nixpkgs/f5951da0620a8bf6f419b7dc65defd13b6feabb9'#{google-chrome,chromium}
$ chromium --version                                                                       
Chromium 135.0.7049.84 

$ google-chrome-stable --version
touch: cannot touch '/home/user/.local/share/applications/mimeapps.list': Read-only file system
Google Chrome 135.0.7049.84
```

Tested with `chromium --user-data-dir=$(mktemp -d)` and `google-chrome-stable --user-data-dir=$(mktemp -d)`, to be clear. Chrome works, chromium has no audio.
