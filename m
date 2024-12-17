From: "kmogged" <kmogged@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buckets: init at 0.75.0
Date: Tue, 17 Dec 2024 15:37:37 +0000
Message-ID: <346573.rc1888724896@nixpkgs.nixlore.dev>
In-Reply-To: <346573.rc1865706429@nixpkgs.nixlore.dev>
References: <346573@nixpkgs.nixlore.dev> <346573.rc1865706429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346573#discussion_r1888724896
X-GitHub-Login: kmogged
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buckets/package.nix b/pkgs/by-name/bu/buckets/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +  name = pname;
> +  extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs) ++ [ pkgs.libsodium ];
> +  extraInstallCommands = ''
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram $out/bin/${pname}

Thank you for the insight. A lot of my nix configurations are reused, but scalability in nixpkgs is more important.
