From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-gyp: add missing libtool dependency on Darwin
Date: Sat, 11 Nov 2023 22:50:29 +0000
Message-ID: <266893.c1806936783@nixpkgs.nixlore.dev>
In-Reply-To: <266893@nixpkgs.nixlore.dev>
References: <266893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266893#issuecomment-1806936783
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Snyk is doing the wrong thing here as buildNpmPackage derivations should not be adding `nodePackages.node-gyp`, as that will inevitably break in novel and exciting ways when it clashes with the node-gyp entrypoint that buildNpmPackage sets up

I'd rather this be fixed at the buildNpmPackage level with just adding `python3` and `darwin.cctools` by default in `nativeBuildInputs` for `buildNpmPackage` derivations
