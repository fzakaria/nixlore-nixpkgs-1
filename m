From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 22 Apr 2025 13:05:12 +0000
Message-ID: <388735.rc2054075377@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2050287083@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2050287083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2054075377
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  # build-system
> +  setuptools,
> +  setuptools-scm,
> +
> +  accelerate,
> +  build,
> +  datasets,
> +  deepspeed ? null,

> `deepspeed` does not support Darwin, so it should not be available on that platform.

Yes, but for this, `lib.optionals stdenv.hostPlatformisLinux [ deepspeed ]` (or `(!stdenv.hostPlatform.isDarwin)`) is enough.
-> No need for `? null`.

If it is not packaged then yes, you should get rid of it. (Leaving the comment is fine).
