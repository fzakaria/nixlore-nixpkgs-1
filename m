From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Mon, 20 May 2024 13:54:47 +0000
Message-ID: <312900.c2120513126@nixpkgs.nixlore.dev>
In-Reply-To: <312900@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#issuecomment-2120513126
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know why NixOS can't enable udev rules from package without manually adding this in configuration.

Because adding packages to the store is an unprivileged action (available to all users), while adding udev rules is a privileged action (requiring elevated privileges, as one create privilege escalation schemes from modifying device access rules).

> I think using it without a module is bad idea because new users may not understand why imsprog can't detect their programmer, because they don't know how to enable the rules.

I believe it is fairly well understood among Nix users what a package can do, and what it can't do. And hence any user that used some non-standard peripheral (think UART transceiver, JTAG ports, ...) already knows the drill of plugging in their stuff to [services.udev.packages](https://search.nixos.org/options?channel=23.11&show=services.udev.packages&from=0&size=50&sort=relevance&type=packages&query=udev). However, there is a first time for everyone, and people trying this for the first time will most likely run into friction. I still prefer exposing users to the detail of "adding a udev rule to the system config" then to "enable the _some_ magical configuration via `programs.xyz.enable = true`. However, this is purely my own take on the matter.

> This program needs additional feature to add macos device detection

What would that be?

> About your package: great job with autopatch hardcoded paths. But do you really need qt5.wrapQtAppsHook and qt5.qttools in buildInputs?

Thank you for pointing this out. `wrapQtAppsHook` in `nativeBuildInputs` definitely is an oversight on my end. ~~I'll `nix build .\#pkgsCross.aarch64-multiplatform.imsprog --print-build-logs` to find out if cross compilation works, that'll provide sufficient evidence whether qt5.qttools is required in `buildInputs` at all.~~ Fails, due to https://github.com/NixOS/nixpkgs/issues/306335 . So let's leave it like it is, likely it will work once https://github.com/NixOS/nixpkgs/issues/306335 lands.
