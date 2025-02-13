From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release 24.11] gradle 8.10.2 -> 8.12
Date: Thu, 13 Feb 2025 12:04:24 +0000
Message-ID: <381494.c2656394080@nixpkgs.nixlore.dev>
In-Reply-To: <381494@nixpkgs.nixlore.dev>
References: <381494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381494#issuecomment-2656394080
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kotlin releases can break builds because Gradle package versions may depend on the bundled Kotlin version, a changed Kotlin version may result in a different dependency version, which means the new version won't be cached (I'm thinking of adding warnings if the build-time version doesn't match the lock-time version). However, this is only a problem in no-internet scenarios like Nix sandbox.
