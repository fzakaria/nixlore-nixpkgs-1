From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygatt: drop nose
Date: Wed, 31 Jul 2024 20:07:19 +0000
Message-ID: <330688.rc1699044960@nixpkgs.nixlore.dev>
In-Reply-To: <330688.rc1699012275@nixpkgs.nixlore.dev>
References: <330688@nixpkgs.nixlore.dev> <330688.rc1699012275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330688#discussion_r1699044960
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygatt/default.nix b/pkgs/development/python-modules/pygatt/default.nix
> @@ -2,51 +2,54 @@
> [...]
>    buildPythonPackage,
>    fetchFromGitHub,
> +  fetchpatch2,
>    mock,
> -  nose,
>    pexpect,
>    pyserial,
> +  enum-compat,

I think it makes sense to just have our `enum-compat` be a stub like our `oldest-supported-numpy`. That way we don’t have to patch or disable dependencies. Indeed, it basically acts like that now, except that it propagates an `enum34` package that is always `null` in practice. So I think this is fine?
