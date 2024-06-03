From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: only generate completions if program can be executed
Date: Mon, 03 Jun 2024 18:05:19 +0000
Message-ID: <316749.c2145819922@nixpkgs.nixlore.dev>
In-Reply-To: <316749@nixpkgs.nixlore.dev>
References: <316749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316749#issuecomment-2145819922
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the emulator fall back to a no-op/passthrough command if `stdenv.buildPlatform == stdenv.hostPlatform`? Is this overkill, or better than the `canExecute` variant?

Yes. I personally don't like bringing the emulator (qemu) into the build closure of packages, shell completions are not critical to the functioning of packages thus not worth it.
