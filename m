From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gren: 0.4.5 -> 0.6.1
Date: Fri, 25 Jul 2025 18:48:30 +0000
Message-ID: <401729.c3119972455@nixpkgs.nixlore.dev>
In-Reply-To: <401729@nixpkgs.nixlore.dev>
References: <401729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401729#issuecomment-3119972455
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a commit that cleans up the package:

It uses `buildNpmPackage` to not have to generate `node_modules` inside of the nixpkgs tree (which is not allowed).

buildNpmPackage correctly installs the binary as written inside package.json, though the wrapping still needed to be done with makeWrapper in postInstall.

I added extra meta fields.

I moved the `backend` package into `passthru.backend` so that it can be build separately if we want to.

Also, I improved the `update.sh` script.

Could you tell me how the versioning / tagging scheme works for `gren`? There's `blob-{version}` and there's `${version}`.
Which one should we be using?
