From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Thu, 22 May 2025 20:16:35 +0000
Message-ID: <407718.rc2103331416@nixpkgs.nixlore.dev>
In-Reply-To: <407718.rc2093836469@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev> <407718.rc2093836469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718#discussion_r2103331416
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedunits/default.nix b/pkgs/development/python-modules/typedunits/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  protobuf,
> +  pyparsing,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage {
> +  pname = "typedunits";
> +  version = "0-unstable-2025-05-09";

I gave fetchPypi a try and it's a mess. They don't have a source distro there, just platform- (and python-) specific [wheels](https://pypi.org/project/typedunits/#files).

I have two options:
1. Go back to github, pin on the commit matching the last wheel release date, and give the developer time to respond, or
2. Write a n-way switch to handle {darwin,linux}x{x86_64,aarch64}x{py312,py313} and a matching shell script to pull all the wheels and calculate their hashes.

Thoughts?
