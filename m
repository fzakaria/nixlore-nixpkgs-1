From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-binary-wrapper: add cc to propagatedBuildInputs
Date: Wed, 15 May 2024 03:33:15 +0000
Message-ID: <311794.c2111516000@nixpkgs.nixlore.dev>
In-Reply-To: <311794@nixpkgs.nixlore.dev>
References: <311794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311794#issuecomment-2111516000
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `cc` to `propagatedBuildInputs` makes derivations with `makeBinaryWrapper` in `nativeBuildInputs` run the cc-wrapper setup hook.
This isn't an issue for derivations using `stdenv`, as the cc setup hook is already run by default. However, derivations that are made with `stdenvNoCC`, e.g. because they're made with `runCommand`, will not run the cc-wrapper setup hook without this change.

For some reason, I don't recall why, the FreeBSD native compiler will not work correctly without the setup hook.
