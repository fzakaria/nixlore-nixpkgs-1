From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce.thunar: not obvious how to overrideAttrs
Date: Sun, 13 Jul 2025 20:09:45 +0000
Message-ID: <424367.c3067276304@nixpkgs.nixlore.dev>
In-Reply-To: <424367@nixpkgs.nixlore.dev>
References: <424367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424367#issuecomment-3067276304
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good find. This should probably be separated into a `thunar-unwrapped` and `thunar` derivation, much like many other packages in Nixpkgs. That would allow you to override the unwrapped, ideally through something like:

```nix
thunar.override (prev: {
  thunar-unwrapped = prev.thunar-unwrapped.override { ... };
})
```
