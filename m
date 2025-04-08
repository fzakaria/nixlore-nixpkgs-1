From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nlopt: fix build, python3Packages.nlopt: init, nlopt: 2.7.1 -> 2.10.0
Date: Tue, 08 Apr 2025 16:06:12 +0000
Message-ID: <392544.rc2033542393@nixpkgs.nixlore.dev>
In-Reply-To: <392544.rc2033102193@nixpkgs.nixlore.dev>
References: <392544@nixpkgs.nixlore.dev> <392544.rc2033102193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544#discussion_r2033542393
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlopt/default.nix b/pkgs/development/libraries/nlopt/default.nix
> @@ -2,50 +2,141 @@
> [...]
> +    ++ lib.optional withOctave octave;
> +
> +  # Python bindings depend on numpy at import time.
> +  propagatedBuildInputs = lib.optional withPython python3Packages.numpy;
> +
> +  separateDebugInfo = true;
> +
> +  cmakeFlags = [

o.o
