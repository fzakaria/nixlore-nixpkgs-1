From: "jsirois" <jsirois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pex: drop phaer from maintainers
Date: Sun, 16 Feb 2025 23:22:28 +0000
Message-ID: <382636.rc1957440610@nixpkgs.nixlore.dev>
In-Reply-To: <382636.rc1957437158@nixpkgs.nixlore.dev>
References: <382636@nixpkgs.nixlore.dev> <382636.rc1957437158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382636#discussion_r1957440610
X-GitHub-Login: jsirois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -2,23 +2,26 @@
>    lib,
>    buildPythonPackage,
>    fetchPypi,
> -  hatchling,
> +  setuptools,

> This does, of course, assume that the initial hash represents a safe binary, but otherwise prevents attacks that involve substituting the binaries

But you could simply do that for the pex whl itself directly, right? Or the sdist, from which you could build the whl. The sdist both has the Pex sources and the binary blobs, all in one shot. This is seeming contrived but I'm sure there is some good reason the git clone for sources is better than the sdist. I actually hemmed and hawed about sticking the blobs in the sdist and chose to do it for cases like yours! But maybe re-packagers don't like working with sdists?
