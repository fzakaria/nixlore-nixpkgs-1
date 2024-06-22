From: "robgssp" <robgssp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbclPackages.cl-autowrap: compile cl-autowrap/libffi
Date: Sat, 22 Jun 2024 21:32:19 +0000
Message-ID: <278663.c2184196729@nixpkgs.nixlore.dev>
In-Reply-To: <278663@nixpkgs.nixlore.dev>
References: <278663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278663#issuecomment-2184196729
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to latest.

I'd argue that merging the packages makes sense, as `cl-plus-c` is a) in the same repo, and b) doesn't include any additional dependencies over `cl-autowrap`. The more questionable inclusion is wrapping `cl-autowrap` and `cl-autowrap/libffi` together, as this means that systems that don't actually use libffi still pull in the dependency. That said, I'd like to leave it as-is since no other lisp package here exposes a slashed system separately afaict. Guix, fwiw, bundles `cl-autowrap` and `cl-plus-c` and doesn't include `/libffi`.

`sdl2` is tested working with the change.

As far as overriding the package but not the alias goes, you're right that it's not ideal but it's also no worse than the status quo - cl-plus-c is currently a separately-specified build of the same repo in imported.nix.

@7c6f434c so in this case `cl-plus-c` isn't just tests, but it is a closely-related library to cl-autowrap so I think it does make sense to bundle their builds together.
