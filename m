From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-cli: init at 0.2.2
Date: Wed, 06 Nov 2024 15:58:02 +0000
Message-ID: <343618.c2460146765@nixpkgs.nixlore.dev>
In-Reply-To: <343618@nixpkgs.nixlore.dev>
References: <343618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343618#issuecomment-2460146765
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I found some packages using [`stdenv.hostPlatform.emulatorAvailable`](https://github.com/NixOS/nixpkgs/blob/f6c1156cbc0307b63074535028ac7f55baf3fb86/lib/systems/default.nix#L297) instead of `stdenv.buildPlatform.canExecute` as recommended [here](https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion-exampleusage-guarded), e.g.: [`ripgrep`](https://github.com/NixOS/nixpkgs/blob/4a8f0d12cbd526041081471da9398c1223e3e3f5/pkgs/tools/text/ripgrep/default.nix#L13) [`yandex-cloud`](https://github.com/NixOS/nixpkgs/blob/4a8f0d12cbd526041081471da9398c1223e3e3f5/pkgs/by-name/ya/yandex-cloud/package.nix#L37).

I know it is not related to this problem but should I switch to `emulator` while fixing the build failure on darwin?
