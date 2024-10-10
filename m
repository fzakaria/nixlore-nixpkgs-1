From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-studio: fix wayland support
Date: Thu, 10 Oct 2024 04:12:20 +0000
Message-ID: <347494.r2358850427@nixpkgs.nixlore.dev>
In-Reply-To: <347494@nixpkgs.nixlore.dev>
References: <347494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347494#pullrequestreview-2358850427
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Ran successfully with

```shell
nix run --impure --expr '(builtins.getFlake "github:nixos/nixpkgs/refs/pull/347494/merge").legacyPackages."${builtins.currentSystem}".android-studio.override {forceWayland = true;}'
```

You might need to enable the unfree env var beforehand to test this.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
