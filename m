From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System service packages should not depend on `systemd` on non-NixOS Linux platforms
Date: Sat, 10 Aug 2024 00:30:06 +0000
Message-ID: <330821.c2278907387@nixpkgs.nixlore.dev>
In-Reply-To: <330821@nixpkgs.nixlore.dev>
References: <330821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330821#issuecomment-2278907387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on systems that already manage services using their own version of systemd

This assumption is wrong. Please familiarize yourself how systemd works and loads units.
The packages most likely draws in a shared object like libudev (see comment above) or sd_notify functionality. Some packages have flags to compile the package without that library (or systemd at all) but the functionality is then missing and we **cannot** compile against the host library as that would be impure.
Generally not every package will have such an option because our first priority is to compile packages for NixOS and only then for other OSs.
Feel free to create PRs for more options to disable systemd as a dependency if that is something supported by upstream but providing this is not a top priority and those packages are currently not cached.
