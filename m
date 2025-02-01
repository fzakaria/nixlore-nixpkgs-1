From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trdsql: init at 1.1.0
Date: Sat, 01 Feb 2025 17:00:55 +0000
Message-ID: <378213.rc1938306803@nixpkgs.nixlore.dev>
In-Reply-To: <378213.rc1937779693@nixpkgs.nixlore.dev>
References: <378213@nixpkgs.nixlore.dev> <378213.rc1937779693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378213#discussion_r1938306803
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trdsql/package.nix b/pkgs/by-name/tr/trdsql/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = "trdsql";
> +    tag = "v${version}";
> +    hash = "sha256-MkjQAOIXnydEmOFnnYrvE2TF2I0GqSrSRUAjd+/hHwc=";
> +  };
> +
> +  vendorHash = "sha256-PoIa58vdDPYGL9mjEeudRYqPfvvr3W+fX5c+NgRIoLg=";
> +
> +  doCheck = false; # panic: open /etc/protocols: operation not permitted

Not really, sorry. You could however disable the checks on darwin only using something like `doCheck = !stdenv.hostPlatform.isDarwin;`
