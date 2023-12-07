From: "wkordalski" <wkordalski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lapce wrongly compiled
Date: Thu, 07 Dec 2023 22:51:00 +0000
Message-ID: <272771.c1846228816@nixpkgs.nixlore.dev>
In-Reply-To: <272771@nixpkgs.nixlore.dev>
References: <272771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272771#issuecomment-1846228816
X-GitHub-Login: wkordalski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quick fix, one can use an overlay:

```nix
final: prev:
{
  lapce = prev.lapce.overrideAttrs (old: {
    env.RELEASE_TAG_NAME = "v${old.version}";
  });
}
```
