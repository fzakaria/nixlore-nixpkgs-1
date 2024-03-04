From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building an ISO from a flake doesn't ensure that experimental-feature flakes is enabled, so `<nixpkgs>` does not evaluate
Date: Mon, 04 Mar 2024 03:19:02 +0000
Message-ID: <292465.c1975604119@nixpkgs.nixlore.dev>
In-Reply-To: <292465@nixpkgs.nixlore.dev>
References: <292465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292465#issuecomment-1975604119
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't affect Hydra because it's not using the flake as far as I know. But we should fix it. I don't think you can redirect the flake ref to a channel very nicely due to it being in a subdirectory, so I think the most expedient move is to just mkdefault the nixpkgs.flake options to false in the installer.
