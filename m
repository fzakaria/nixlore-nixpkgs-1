From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Sun, 13 Jul 2025 21:06:28 +0000
Message-ID: <424105.r3014311647@nixpkgs.nixlore.dev>
In-Reply-To: <424105@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#pullrequestreview-3014311647
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

cc @NixOS/java

We already have too many near‐indistinguishable OpenJDK builds in Nixpkgs, and they receive insufficient maintenance as it is. The Temurin build scripts are fairly lightweight wrappers around the native OpenJDK source build, which we already have packages for (that are in need of more maintenance and clean‐up).

We could use the Temurin scripts to drive the build of our `openjdk` packages, but when I looked into it, it seemed like it would add rather than reduce complexity. We should definitely not add these as separate packages without very good reason.
