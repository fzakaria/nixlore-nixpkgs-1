From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] mastodon: 4.2.4 -> 4.2.5
Date: Thu, 01 Feb 2024 16:39:39 +0000
Message-ID: <285565.c1921741587@nixpkgs.nixlore.dev>
In-Reply-To: <285565@nixpkgs.nixlore.dev>
References: <285565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285565#issuecomment-1921741587
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While waiting for the channels to catch up, it's possible to use this overlay to have the security fix ready asap :

```
nixpkgs.overlays = [
  (final: prev:
     rec {
       mastodon = prev.mastodon.override {
         version = "4.2.5";
         patches = [
           (final.fetchpatch {
             url = "https://github.com/mastodon/mastodon/compare/v4.2.4...v4.2.5.patch";
             hash = "sha256-CtzYV1i34s33lV/1jeNcr9p/x4Es1zRaf4l1sNWVKYk=";
           })
         ];
       };
     })
 ];
```
