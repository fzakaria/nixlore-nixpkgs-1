From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyroscope: init at 1.13.4
Date: Wed, 18 Jun 2025 04:49:34 +0000
Message-ID: <417723.c2982674574@nixpkgs.nixlore.dev>
In-Reply-To: <417723@nixpkgs.nixlore.dev>
References: <417723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417723#issuecomment-2982674574
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream distributes the `pyroscope` & `profilecli` binaries on their own ~~(I believe the UI is distributed in the OCI image)~~[^1].

EDIT: actually it looks like the UI might just be in maintenance mode? most of the `public/` sub-directory hasn't been touched in 2 years.

it looks like someone's got an [AUR package for `pyroscope-bin`](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=pyroscope-bin) that just grabs the release binaries, `systemd` units, etc.[^2] and puts them in the expected project directory.

end-users should be able to just point Grafana at a running `pyroscope` instance to visualize the profiles stored there.

---

[^1]: see the [v1.13.14 release assets](https://github.com/grafana/pyroscope/releases/tag/v1.13.4)
[^2]: there's not much in [the unit file](https://github.com/grafana/pyroscope/blob/v1.13.4/tools/packaging/pyroscope.service), and what's there hard-codes some paths that the NixOS module will just override anyway; I'll hold off packaging it until the module itself gets written, since I think we'd just end up re-implementing it anyway.
