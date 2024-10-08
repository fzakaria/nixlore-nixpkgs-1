From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdkit: init at 1.40.4
Date: Tue, 08 Oct 2024 06:28:20 +0000
Message-ID: <345918.rc1791271244@nixpkgs.nixlore.dev>
In-Reply-To: <345918.patch.9d0f47a5bb8e@nixpkgs.nixlore.dev>
References: <345918@nixpkgs.nixlore.dev> <345918.patch.9d0f47a5bb8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345918#discussion_r1791271244
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbdkit/package.nix b/pkgs/by-name/nb/nbdkit/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  ];
> +
> +  installFlags = [ "bashcompdir=$(out)/share/bash-completion/completions" ];
> +
> +  postInstall = ''
> +    for bin in $out/bin/*; do
> +      wrapProgram "$bin" \
> +        --prefix PATH     : "$out/bin:${e2fsprogs}/bin:${cdrkit}/bin"

* Shell indent is typically 4 chars?
* Why lots of space in "--prefix PATH [spaaaace] :"?
* Use makeBinPath? `--prefix PATH : "$out/bin:${lib.makeBinPath [ e2fsprogs cdrkit ]}"`
