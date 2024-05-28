From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] violet: init at 0.4.6
Date: Tue, 28 May 2024 14:00:29 +0000
Message-ID: <315319.rc1617301546@nixpkgs.nixlore.dev>
In-Reply-To: <315319.patch.8f2509d79f29@nixpkgs.nixlore.dev>
References: <315319@nixpkgs.nixlore.dev> <315319.patch.8f2509d79f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315319#discussion_r1617301546
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/violet/package.nix b/pkgs/by-name/vi/violet/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "violet";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-a/WRFr6C6MWQBAG0PIDdSRVd4wnQgchPeTMoxUa2Qus=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +

Some useful add-ons:

```suggestion

  passthru = {
    updateScript = nix-update-script { };
    tests = testers.testVersion {
      package = violet;
    };
  };

```
