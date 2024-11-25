From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-{sdk,runtime,aspnetcore}_{6,7}: mark as EOL
Date: Mon, 25 Nov 2024 13:35:54 +0000
Message-ID: <358533.c2498042347@nixpkgs.nixlore.dev>
In-Reply-To: <358533@nixpkgs.nixlore.dev>
References: <358533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358533#issuecomment-2498042347
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m worried about the blast radius too, but – .NET 6 has been end‐of‐life for half a year now, we can’t release 24.11 in a week’s time with versions of a complex JIT runtime that don’t have upstream security support and in the case of .NET 6 surely have known security issues that would have been fixed if they weren’t EOL. I’m not an expert in .NET, of course, so I’m not very well‐placed to coordinate a mass migration, but all the packages will still be possible to use past the security warning and migrating packages to supported versions can happen afterwards. Generally we try to remove stuff that is going to go EOL earlier in the release process than this, but I think nobody was aware of the situation here until it was [brought up on Matrix](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$UXz3-M3UdMEE73bIr9r7GVqxWMFkNyMSSxSqCtHl88I?via=nixos.org&via=matrix.org&via=tchncs.de).

As far as the targeting packages go – are those basically just interface definitions? I think those are fine, since in practice they’ll be running on a runtime that we can support.
