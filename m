From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-adventure: init at 1.20
Date: Sun, 12 Jan 2025 19:52:19 +0000
Message-ID: <370955.rc1912524819@nixpkgs.nixlore.dev>
In-Reply-To: <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
References: <370955@nixpkgs.nixlore.dev> <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370955#discussion_r1912524819
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-adventure/package.nix b/pkgs/by-name/op/open-adventure/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    # Replace /bin/echo with the actual path in the nix store
> +    substituteInPlace tests/tapview --replace-fail "/bin/echo" ${lib.getExe' coreutils "echo"}
> +  '';
> +
> +  postBuild = ''
> +    make advent.6
> +  '';

Please use [`buildFlags`](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-buildFlags) instead.
