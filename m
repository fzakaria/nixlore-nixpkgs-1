From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magicrescue: init at 1.1.10-unstable-2021-09-12
Date: Sun, 03 Mar 2024 01:31:08 +0000
Message-ID: <289533.rc1510125323@nixpkgs.nixlore.dev>
In-Reply-To: <289533.rc1509759492@nixpkgs.nixlore.dev>
References: <289533@nixpkgs.nixlore.dev> <289533.rc1509759492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289533#discussion_r1510125323
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magicrescue/package.nix b/pkgs/by-name/ma/magicrescue/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [
> +    gdbm
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace magicsort \
> +      --replace /usr/bin/perl ${lib.getExe perl}
> +  '';

@a-n-n-a-l-e-e by removing `substituteinPlace`, did you test that `magicsort` is correctly working on the `perl` part?
