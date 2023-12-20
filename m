From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chiaki4deck: 1.4.1 -> 1.5.1
Date: Wed, 20 Dec 2023 20:58:43 +0000
Message-ID: <274766.rc1433178223@nixpkgs.nixlore.dev>
In-Reply-To: <274766.patch.65009b060723@nixpkgs.nixlore.dev>
References: <274766@nixpkgs.nixlore.dev> <274766.patch.65009b060723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274766#discussion_r1433178223
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/chiaki4deck/default.nix b/pkgs/games/chiaki4deck/default.nix
> @@ -54,6 +55,16 @@ mkDerivation rec {
> [...]
> +    python3.pkgs.requests
> +  ];
> +
> +  postInstall = ''
> +    install -Dm755 $src/scripts/psn-account-id.py $out/bin/psn-account-id
> +  '';
> +
> +  postFixup = "wrapPythonPrograms";

```suggestion
  postFixup = ''
    wrapPythonPrograms
  '';
```

To make sure it is a "script"
