From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Remove test & runtime dependencies from build time closure tracking issue
Date: Tue, 27 Feb 2024 03:01:37 +0000
Message-ID: <272178.c1965701498@nixpkgs.nixlore.dev>
In-Reply-To: <272178@nixpkgs.nixlore.dev>
References: <272178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272178#issuecomment-1965701498
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where would you do the patching/wrapping of executables in this case? Still in the installed derivation minus the Python run-time dependencies?

Exactly. `$PATH` would still be patched in the `buildPythonPackage` build, and the wrapping of the Python environment would happen in the derivation that aggregates the Python environment (`buildPythonApplication`/`python3.withPackages`/`python3Packages.requiredPythonModules`).
