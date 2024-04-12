From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpupower-gui launches through CLI but fails to launch through .desktop file
Date: Fri, 12 Apr 2024 09:51:01 +0000
Message-ID: <303084.c2051434855@nixpkgs.nixlore.dev>
In-Reply-To: <303084@nixpkgs.nixlore.dev>
References: <303084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303084#issuecomment-2051434855
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `glib` is [already in `buildInputs`](https://github.com/NixOS/nixpkgs/blob/04326b244c47b983282d61645c2822cf0e352931/pkgs/os-specific/linux/cpupower-gui/default.nix#L68). If we patch the `.desktop` file to refer to this dependency, won't this be automatically handled? It won't be in `PATH` but the dependency will be on the system so referring to it with full path should be fine. I thought this is how it is handled in other cases where we want to avoid searching `PATH`.

No. Inputs only make it available during build. It is up to the builder to ensure the dependencies are available at runtime – by patching the source code, passing appropriate build flags or modifying the build artefacts. For example, the generic builder does this for inputs that are ELF libraries, `buildPythonPackage` does this for Python packages that are in propagated inputs…

The issue is that there is no good option for what builder could do:

- it could patch the `Exec=` path to be absolute but then you get issues with GC when menu editor/autostart tool copies it, see https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-950292530,
- the package could modify the user environment to put glib in it when installed. This is what `propagatedUserEnvPkgs` does but that breaks the expectation that Nix packages are self-contained and I think it is just awful.
