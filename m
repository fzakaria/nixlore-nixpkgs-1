From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jellyfin-web-10.9.1
Date: Thu, 16 May 2024 01:58:57 +0000
Message-ID: <312048.c2113810483@nixpkgs.nixlore.dev>
In-Reply-To: <312048@nixpkgs.nixlore.dev>
References: <312048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312048#issuecomment-2113810483
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/311957 for me (not yet in nixos-23.11, only in release-23.11); the below overlay copies that change to use locally:

```nix
(final: prev: {
  # TODO: https://github.com/NixOS/nixpkgs/pull/311957
  jellyfin-web = prev.jellyfin-web.override {
    buildNpmPackage = final.buildNpmPackage.override {
      nodejs = final.nodejs_20;
    };
  };
})
```
