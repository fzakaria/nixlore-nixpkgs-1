From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin/jellyfin-web: 10.8.13 -> 10.9.1
Date: Sun, 12 May 2024 19:21:37 +0000
Message-ID: <310932.c2106349779@nixpkgs.nixlore.dev>
In-Reply-To: <310932@nixpkgs.nixlore.dev>
References: <310932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310932#issuecomment-2106349779
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aligned_alloc` requires at least the 10.15 SDK. Since that’s not (yet) available in nixpkgs, you need to use the 11.0 SDK. The following `stdenv` override for Darwin should let it build on x86_64-darwin.

```nix
overrideSDK stdenv {
  darwinMinVersion = "10.15";
  darwinSdkVersion = "11.0";
}
```
