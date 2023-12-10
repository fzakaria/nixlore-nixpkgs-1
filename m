From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] seabios: 1.16.2 -> 1.16.3 (plus misc updates)
Date: Sun, 10 Dec 2023 19:14:33 +0000
Message-ID: <271008.rc1421802056@nixpkgs.nixlore.dev>
In-Reply-To: <271008.rc1421797071@nixpkgs.nixlore.dev>
References: <271008@nixpkgs.nixlore.dev> <271008.rc1421797071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271008#discussion_r1421802056
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seabios/package.nix b/pkgs/by-name/se/seabios/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  buildInputs = [ acpica-tools ];
> +
> +  strictDeps = true;
> +
> +  hardeningDisable = [ "pic" "stackprotector" "fortify" ];
> +
> +  postConfigure = ''
> +    cp ${./config.txt} .config

For the reviewer, it's easier to have everything in the same file rather than jumping, especially if the other file is small enough to be inlined.
