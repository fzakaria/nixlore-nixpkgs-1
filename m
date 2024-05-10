From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.accelerate: disable problematic tests on aarch64-linux
Date: Fri, 10 May 2024 07:24:19 +0000
Message-ID: <310406.c2104066814@nixpkgs.nixlore.dev>
In-Reply-To: <310406@nixpkgs.nixlore.dev>
References: <310406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310406#issuecomment-2104066814
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite odd. It seems like the build sandbox does not mount the required sysfs bits, and psutil takes a different path for resolving core count on arm vs x86.
