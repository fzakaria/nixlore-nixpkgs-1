From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shipwright: 8.0.6 -> 9.0.2, update darwin dependencies and use applyPatches, include git build details, fix dev builds
Date: Tue, 22 Apr 2025 23:26:32 +0000
Message-ID: <395867.c2822696727@nixpkgs.nixlore.dev>
In-Reply-To: <395867@nixpkgs.nixlore.dev>
References: <395867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395867#issuecomment-2822696727
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qubitnano Good catch. `CFBundleShortVersionString` is just metadata, and Apple expects a plain SemVer value there (e.g. `9.0.5`). In theory, macOS tools could read it for update checks, but those tools aren’t part of a typical Nix workflow. So I’m fine with leaving it as‑is.
