From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdk24: openjdk-24.0.1+9 build failure on java.lang.IllegalArgumentException duplicate element jdk.jsobject
Date: Mon, 25 Aug 2025 20:30:43 +0000
Message-ID: <412283.c3221648465@nixpkgs.nixlore.dev>
In-Reply-To: <412283@nixpkgs.nixlore.dev>
References: <412283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412283#issuecomment-3221648465
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause of the problem may be this change in OpenJDK 24:
https://github.com/openjdk/jfx24u/blob/master/doc-files/release-notes-24.md#the-jdkjsobject-module-is-now-included-with-javafx

I can reproduce using:
 `nix shell --expr 'with import <nixpkgs> {}; openjdk24.override { enableJavaFX = true; }' --impure`

I also just submitted PR #436889 which I also expect to show the same failure in CI.
