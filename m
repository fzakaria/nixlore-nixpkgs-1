From: "TheNeikos" <TheNeikos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: Use nixfmt-rfc-style from buildPackages set
Date: Tue, 27 May 2025 18:13:33 +0000
Message-ID: <411477.c2913496038@nixpkgs.nixlore.dev>
In-Reply-To: <411477@nixpkgs.nixlore.dev>
References: <411477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411477#issuecomment-2913496038
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was first introduced in https://github.com/NixOS/nixpkgs/pull/368081. I cannot see a specific reason why `pkgs` was used rather than `buildPackages`.

I came about this due to `nixfmt-rfc-style` not cross-building on x86_64 / aarch64, although I am not using it anywhere specifically.

Seeing the `pkgs` in a cross-package setting made me suspicious, and thinking about what the code is doing led me to believe that `buildPackages` is the better source for it.
