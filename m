From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Thu, 23 Nov 2023 03:57:32 +0000
Message-ID: <268378.c1823793619@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-1823793619
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly, I'm unsure as to the whole scope of what python-packages covers.

If a thing can/needs to be `import`-ed or discovered via the `.dist-info` (pkg_resources/importlib.metadata/etc), then it goes in `pythonXPackages`. If a thing only exposes `bin/`, it just goes in `pkgs` as a `buildPythonApplication`. In the latter case it'll be wrapped so as not to contaminate the `PYTHONPATH` for other derivations
