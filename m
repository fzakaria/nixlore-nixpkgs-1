From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbd: init at 1.37
Date: Tue, 20 Feb 2024 23:57:31 +0000
Message-ID: <290280.rc1496696363@nixpkgs.nixlore.dev>
In-Reply-To: <290280.patch.8cdaf9cd1492@nixpkgs.nixlore.dev>
References: <290280@nixpkgs.nixlore.dev> <290280.patch.8cdaf9cd1492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290280#discussion_r1496696363
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbd/package.nix b/pkgs/by-name/sb/sbd/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +    "CC=cc"
> +  ];
> +
> +  buildPhase = lib.optionals stdenv.isLinux [ "make -s unix" ] ++ lib.optionals stdenv.isDarwin [ "make -s darwin" ] ++ lib.optionals stdenv.hostPlatform.isWindows [ "make -s win32" ];

```suggestion
  buildFlags = lib.optional stdenv.isLinux "unix"
               ++ lib.optional stdenv.isDarwin "darwin"
               ++ lib.optional stdenv.hostPlatform.isWindows "win32";
```
https://nixos.org/manual/nixpkgs/stable/#build-phase

overriding buildPhase makes the changes to `makeFlags` pointless as seen by the darwin build [failure](https://github.com/NixOS/nixpkgs/pull/290280/checks?check_run_id=21794031612)
