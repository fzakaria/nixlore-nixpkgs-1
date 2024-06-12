From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple libXNVCtrl in system after update
Date: Wed, 12 Jun 2024 16:44:01 +0000
Message-ID: <319167.c2163486175@nixpkgs.nixlore.dev>
In-Reply-To: <319167@nixpkgs.nixlore.dev>
References: <319167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319167#issuecomment-2163486175
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The impure deployment has been removed in one of the PRs linked above. Since it's an interface to a versioned X protocol extension it doesn't actually matter what version you use as a client.

Letting multiple versions of the library into the closure is redundant, and if we can cut that off we should. I lost the reference, but I must've had mentioned in one of those issues/PRs that if we believe `libXNVCtrl` isn't tied to the particular `nvidia_x11` we should move it to the top-level (`pkgs/by-name`). That would, on one hand, make it easier to have a single fix-point for the package, and on the other that'd let us avoid referencing concrete `linuxPackages` from Nixpkgs (which is usually a mistake but in case of libXNVCtrl a compromise)
