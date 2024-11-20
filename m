From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't mark tk as broken on Darwin
Date: Wed, 20 Nov 2024 20:46:01 +0000
Message-ID: <357222.c2489511268@nixpkgs.nixlore.dev>
In-Reply-To: <357222@nixpkgs.nixlore.dev>
References: <357222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357222#issuecomment-2489511268
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ]` to `buildInputs` will fix the `x86_64-darwin` build (assuming the `aarch64-darwin` one goes through).
