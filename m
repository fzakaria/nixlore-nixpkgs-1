From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk: init at 3.0.0
Date: Tue, 21 Nov 2023 16:32:28 +0000
Message-ID: <268128.rc1400867283@nixpkgs.nixlore.dev>
In-Reply-To: <268128.rc1400828716@nixpkgs.nixlore.dev>
References: <268128@nixpkgs.nixlore.dev> <268128.rc1400828716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268128#discussion_r1400867283
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdk/package.nix b/pkgs/by-name/pd/pdk/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  gemdir = ./.;
> +  exes = [ "pdk" ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postBuild = ''
> +    wrapProgram $out/bin/pdk --prefix PATH : ${lib.makeBinPath [ gnumake ]}
> +  '';

Because it calls make in some subcommands, e.g. in `pdk new module [name]`.
