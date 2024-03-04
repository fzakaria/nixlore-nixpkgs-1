From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondsel: init at 2024.1.0
Date: Mon, 04 Mar 2024 13:26:55 +0000
Message-ID: <284996.c1976580310@nixpkgs.nixlore.dev>
In-Reply-To: <284996@nixpkgs.nixlore.dev>
References: <284996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284996#issuecomment-1976580310
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the check `Check pkgs/by-name / check` wants that the package is defined in `pkgs/by-name/on/ondsel`

Yes, but I'm not sure that is correct in this case. The package is a fork of freecad, which overrides the source and otherwise uses most of it's derivation. I put it next to freecad the same way other forks (e.g. `orca-slicer` from `bambu-studio`) where packaged. If maintainers really want it in `by-name` I can move it.

There is one remaning issue with my PR though: It builds fine, but even though I specified the ondsel source when I run `result/bin/frecead` it starts freecad instead of ondsel. I'm a bit stuck there, not sure why it does that since it is pulling and building the correct source. The ondsel executable is called "freecad" in the appimage aswell, but displays the ONDSEL ascii art when starting in a terminal. The result from my build still shows the FREECAD ascii.

Maybe someone can give me some pointers
