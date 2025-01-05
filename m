From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-adventure: init at 1.20
Date: Sun, 05 Jan 2025 03:34:11 +0000
Message-ID: <370955.rc1903189900@nixpkgs.nixlore.dev>
In-Reply-To: <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
References: <370955@nixpkgs.nixlore.dev> <370955.patch.1bd30bda6670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370955#discussion_r1903189900
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-adventure/package.nix b/pkgs/by-name/op/open-adventure/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  preCheck = ''
> +    # Fix the lack of the = symbol in the cli of cppcheck
> +    substituteInPlace Makefile --replace-fail "--template " "--template="
> +
> +    # Replace /bin/echo with the actual path in the nix store
> +    substituteInPlace tests/tapview --replace-fail "/bin/echo" ${coreutils}/bin/echo

```suggestion
    substituteInPlace tests/tapview --replace-fail "/bin/echo" ${lib.getExe' coreutils "echo"}
```
