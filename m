From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.audiotools: 3.1.1 -> 3.1.1-unstable-2020-07-29
Date: Mon, 10 Mar 2025 09:59:17 +0000
Message-ID: <386416.rc1986964836@nixpkgs.nixlore.dev>
In-Reply-To: <386416.rc1986893599@nixpkgs.nixlore.dev>
References: <386416@nixpkgs.nixlore.dev> <386416.rc1986893599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386416#discussion_r1986964836
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/audiotools/default.nix b/pkgs/development/python-modules/audiotools/default.nix
> @@ -7,26 +7,59 @@
> [...]
> +
> +  preConfigure = ''
> +    # needed because mp3lame is not reported in pkg-config
> +    substituteInPlace setup.cfg \
> +      --replace-fail "mp3lame:           probe" "mp3lame:           yes"
> +  '';
> +
> +  # needed for the PY_SSIZE_T_CLEAN macro

I might not have been obvious (sorry) that I was talking about this comment:
`# needed for the PY_SSIZE_T_CLEAN macro`
