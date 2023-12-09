From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pint: init at 0.51.0
Date: Sat, 09 Dec 2023 10:46:54 +0000
Message-ID: <272939.rc1421395545@nixpkgs.nixlore.dev>
In-Reply-To: <272939.rc1421395188@nixpkgs.nixlore.dev>
References: <272939@nixpkgs.nixlore.dev> <272939.rc1421395188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272939#discussion_r1421395545
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pint/package.nix b/pkgs/by-name/pi/pint/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    "-w"
> +    "-X=main.version=${version}"
> +    "-X=main.commit=${src.rev}"
> +  ];
> +
> +  preCheck = ''
> +    substituteInPlace internal/git/git.go \
> +      --replace '.Command("git"' '.Command("${lib.getExe git}"'

I know, I think it's best to do it that way, the program is compiled first, so the source code is not modified. Then the tests are ran, so the code is only patched to make the tests pass.
