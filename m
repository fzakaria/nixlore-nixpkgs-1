From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: 4.9.3 -> 5.0.0
Date: Thu, 04 Apr 2024 13:53:57 +0000
Message-ID: <299302.c2037285601@nixpkgs.nixlore.dev>
In-Reply-To: <299302@nixpkgs.nixlore.dev>
References: <299302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299302#issuecomment-2037285601
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

- Podman switched to `passt` for user level networking (#265409). Is it not needed here?

- I needed to patch the paths in `vendor/github.com/containers/common/pkg/config/default.go`. Without that patch, it tried to run executables in `/usr/bin`, ignoring the `PATH` built by the nixpkgs wrapper. Have you run into this?

Reference: https://github.com/NixOS/nixpkgs/pull/301553
