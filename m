From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql with pythonSupport = true
Date: Thu, 09 Jan 2025 18:34:02 +0000
Message-ID: <372333.c2581001005@nixpkgs.nixlore.dev>
In-Reply-To: <372333@nixpkgs.nixlore.dev>
References: <372333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372333#issuecomment-2581001005
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `mkDerivation` wouldn't do anything with it in `buildInputs`.

It would link to it. So for cross-compiling this is important, imho.

Or to put it the other way around: The fact that putting python in nativeBuildInputs makes the build succeed is not because python is a build tool - it's because PostgreSQL's configure script is really bad at cross-compiling and detecting dependencies properly.

PostgreSQL needs python at run-time for `plpython3u`. So it needs to link the hostPlatform's variant, not the buildPlatform's one.
