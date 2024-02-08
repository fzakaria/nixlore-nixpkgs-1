From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcm: init at 1.0.2
Date: Thu, 08 Feb 2024 20:08:47 +0000
Message-ID: <287210.rc1483537219@nixpkgs.nixlore.dev>
In-Reply-To: <287210.patch.4e0e303fec66@nixpkgs.nixlore.dev>
References: <287210@nixpkgs.nixlore.dev> <287210.patch.4e0e303fec66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287210#discussion_r1483537219
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qc/qcm/package.nix b/pkgs/by-name/qc/qcm/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  qtWrapperArgs = [
> +    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath cubeb.passthru.backendLibs}"
> +  ];
> +
> +  postInstall = ''
> +    rm -r $out/{include,lib/cmake}
> +  '';

What's this for?
