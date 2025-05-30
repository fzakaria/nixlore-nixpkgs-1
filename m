From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nohang: init at 0.2.0, nixos/nohang: init
Date: Fri, 30 May 2025 07:15:59 +0000
Message-ID: <409254.rc2115287638@nixpkgs.nixlore.dev>
In-Reply-To: <409254.patch.12c0a7fc520a@nixpkgs.nixlore.dev>
References: <409254@nixpkgs.nixlore.dev> <409254.patch.12c0a7fc520a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409254#discussion_r2115287638
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nohang/package.nix b/pkgs/by-name/no/nohang/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    patchShebangs src
> +    substituteInPlace src/* --replace 'notify-send' '${libnotify}/bin/notify-send' --replace 'sudo' '${sudo}/bin/sudo'
> +  '';
> +
> +  buildInputs = [ python3 ];

If Python is used as a build tool and not a library, then it should be part of `nativeBuildInputs`. Although, it looks like the tool itself is just a Python script...? Weird.

```suggestion
  nativeBuildInputs = [ python3 ];
```
