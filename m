From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: add ozone platform hint for wayland
Date: Mon, 19 Aug 2024 20:43:49 +0000
Message-ID: <335867.c2297421264@nixpkgs.nixlore.dev>
In-Reply-To: <335867@nixpkgs.nixlore.dev>
References: <335867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335867#issuecomment-2297421264
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plexamp uses `appimageTools.wrapType2` which doesn't seem to accept `nativeBuildInputs` (it forwards its args to `buildFHSEnv`) - I copied sourcing the setup hook from another app image because of this.

I can change it to source the binary wrapper setup hook, but it seems like it needs `set +u` before `wrapProgram` as otherwise I get:
```text
/nix/store/hpdx3zx4jxpk8qw2ggk2aqfa4y1npja0-make-binary-wrapper-hook/nix-support/setup-hook: line 152: flagsBefore: unbound variable
```
