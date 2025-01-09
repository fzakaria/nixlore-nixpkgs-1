From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ImageMagick: use same version as main imagemagick package
Date: Thu, 09 Jan 2025 14:35:21 +0000
Message-ID: <372231.c2580403278@nixpkgs.nixlore.dev>
In-Reply-To: <372231@nixpkgs.nixlore.dev>
References: <372231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372231#issuecomment-2580403278
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp

> The `chmod -R +rwX .` looks a bit unusual, could you help me understand why this is needed?

Oops - forgot to comment that part. Yeah, like @wentasah said, since `imagemagick.src` is the actual unpacked directory and not just an archive, the permissions in the working copy are all set as read-only. The default `unpackPhase` normally fixes this automatically:
https://github.com/NixOS/nixpkgs/blob/8258818bb0bbfe0641f038bafd461842009cc3ec/pkgs/stdenv/generic/setup.sh#L1329-L1334
But it only does it for the directory I set as `sourceRoot`, which in this case is the `PerlMagick` subdirectory - and I needed `./configure` to be able to write to the rest of the source tree as well.

I wrote that command from memory, and it probably ought to be `chmod -R u+w .` to match `unpackPhase`.
