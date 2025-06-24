From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unity-test: refactor, add configuration options, pkg-config output, and check phase
Date: Tue, 24 Jun 2025 20:47:27 +0000
Message-ID: <388787.c3001816714@nixpkgs.nixlore.dev>
In-Reply-To: <388787@nixpkgs.nixlore.dev>
References: <388787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388787#issuecomment-3001816714
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok the issues seem to be:

1. In the tests, `-m64` is hardcoded, but that is not valid in the arm backends. The equivalent would be something like `-march=armv8-a`
2. gcc is hardcoded, but Clang is used in the Darwin stdenv.
