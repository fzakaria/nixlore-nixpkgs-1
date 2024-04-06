From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qpakman: init at unstable-2024-03-07
Date: Sat, 06 Apr 2024 01:30:34 +0000
Message-ID: <301876.rc1554475193@nixpkgs.nixlore.dev>
In-Reply-To: <301876.patch.1a4ea448cc7b@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev> <301876.patch.1a4ea448cc7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876#discussion_r1554475193
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/fhomolka/qpakman";
> +    description = "A command-line tool for managing PAK and WAD files from QuakeI/II & Hexen II";
> +    longDescription = '''';
> +    license = licenses.gpl2Plus;
> +    maintainers = [ ];
> +    platforms = platforms.unix;
> +  };

Could you also set the `mainProgram` attribute of `meta` to `qpakman`? This will make things like `nix run nixpkgs#qpakman` work. Right now it will work since the `pname` and the `mainProgram` are the same, but this behavior is being deprecated, so derivations that have a "primary" program should set `mainProgram` from now on.
