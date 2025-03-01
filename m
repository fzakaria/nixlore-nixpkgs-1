From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nicegui: patch version in pyproject.toml
Date: Sat, 01 Mar 2025 21:16:42 +0000
Message-ID: <386199.c2692423766@nixpkgs.nixlore.dev>
In-Reply-To: <386199@nixpkgs.nixlore.dev>
References: <386199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386199#issuecomment-2692423766
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know a user that uses nicegui with nix and can say why it's different for them?
> 
> From what I gleamed from a old discussion at nicegui, the static files in a virtualenv installation are in `.venv/lib/python3.12/site-packages/nicegui/static`.
> 
> In the nix-installation with a nix-shell I just found `/nix/store/kadadmsgpkvqqgfblpx711va3qbyr03q-python3-3.12.9-env/bin/nicegui-pack` and `[...]/bin/.nicegui-pack-wrapped` but `[...]/lib` has no nicegui files.
> 
> The static files are added in `main.py` in the line `app.add_static_files('/static', str(Path(__file__).parent / 'website' / 'static'))`

Are these files mentioned in the package's metadata? All non-python files that are expected to be copied to the installation directory must be mentioned explicitely.
