From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sideband: init at 1.6.1
Date: Wed, 02 Jul 2025 06:35:40 +0000
Message-ID: <421656.rc2179236559@nixpkgs.nixlore.dev>
In-Reply-To: <421656.patch.c4cde9658047@nixpkgs.nixlore.dev>
References: <421656@nixpkgs.nixlore.dev> <421656.patch.c4cde9658047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421656#discussion_r2179236559
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lxst/default.nix b/pkgs/development/python-modules/lxst/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    (soundcard.override { numpy = numpy_1; })
> +  ];
> +
> +  meta = with lib; {
> +    description = "A simple and flexible real-time streaming format and delivery protocol for Reticulum";
> +    homepage = "https://github.com/markqvist/LXST";
> +    license = licenses.cc-by-nc-nd-40;
> +  };

```suggestion
  meta = {
    description = "A simple and flexible real-time streaming format and delivery protocol for Reticulum";
    homepage = "https://github.com/markqvist/LXST";
    license = lib.licenses.cc-by-nc-nd-40;
    mainProgram = "rnphone";
  };
```
https://github.com/markqvist/LXST/blob/a0098cf74fb68d615c14951ccebae75d7797e374/setup.py#L40
