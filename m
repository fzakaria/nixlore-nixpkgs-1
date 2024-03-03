From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magicrescue: init at 1.1.10-unstable-2021-09-12
Date: Sun, 03 Mar 2024 02:01:35 +0000
Message-ID: <289533.rc1510139792@nixpkgs.nixlore.dev>
In-Reply-To: <289533.rc1509759492@nixpkgs.nixlore.dev>
References: <289533@nixpkgs.nixlore.dev> <289533.rc1509759492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289533#discussion_r1510139792
X-GitHub-Login: ghost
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

https://nixos.org/manual/nixpkgs/unstable/#patch-shebangs.sh

`patchShebangs --host $out` is run in the fixupPhase and will update the shebang of executable scripts for programs installed on the host. thus putting perl in buildInputs allows patchShebangs to find perl and thus will patch the script.

however you should validate it works.
