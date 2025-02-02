From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: update hooks
Date: Sun, 02 Feb 2025 20:48:42 +0000
Message-ID: <378927.c2629549445@nixpkgs.nixlore.dev>
In-Reply-To: <378927@nixpkgs.nixlore.dev>
References: <378927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378927#issuecomment-2629549445
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `appendToVar postPhases addBinToPath` <- this?

Not `postPhases`, `postPhases` is post all the phases, that is after the fixup phase, instead we want the hook to run after stdenv setup, that's where `postHooks` are.
