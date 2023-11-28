From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Tue, 28 Nov 2023 16:43:15 +0000
Message-ID: <270475.rc1408071496@nixpkgs.nixlore.dev>
In-Reply-To: <270475.patch.da91e4d75b1c@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.patch.da91e4d75b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1408071496
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-restic-exporter/package.nix b/pkgs/by-name/pr/prometheus-restic-exporter/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "restic-exporter";
> +    rev = version;
> +    hash = "sha256-Qwhlecginl5+V+iddN/vIHfJA1kQOZtscECsoD4LJPE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    (python3.withPackages (ps: [ ps.prometheus-client ]))
> +  ];

Does it not need python + prometheus-client during runtime? This seems like it should be `buildInputs`.
