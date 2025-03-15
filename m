From: "atar13" <atar13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundalike: init at 0.1.2
Date: Sat, 15 Mar 2025 05:55:42 +0000
Message-ID: <388332.rc1996606367@nixpkgs.nixlore.dev>
In-Reply-To: <388332.rc1996310143@nixpkgs.nixlore.dev>
References: <388332@nixpkgs.nixlore.dev> <388332.rc1996310143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388332#discussion_r1996606367
X-GitHub-Login: atar13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundalike/package.nix b/pkgs/by-name/so/soundalike/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  # soundalike depends on fpcalc (chromparint) at runtime, so we
> +  # need to use wrapProgram to make it available
> +  postInstall = ''
> +    wrapProgram $out/bin/soundalike \
> +      --prefix PATH : ${lib.makeBinPath [ chromaprint ]}
> +  '';
> +

Updated in latest commit: https://github.com/NixOS/nixpkgs/pull/388332/commits/bd9ebda4bf20d7b53b76e1509aba7ceacfd9988e
