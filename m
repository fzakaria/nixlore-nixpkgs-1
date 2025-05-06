From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camilladsp: init at 3.0.1
Date: Tue, 06 May 2025 16:46:30 +0000
Message-ID: <403234.rc2075890764@nixpkgs.nixlore.dev>
In-Reply-To: <403234.patch.222b02efef34@nixpkgs.nixlore.dev>
References: <403234@nixpkgs.nixlore.dev> <403234.patch.222b02efef34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403234#discussion_r2075890764
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/camilladsp/package.nix b/pkgs/by-name/ca/camilladsp/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libpulseaudio
> +    openssl
> +  ] ++ lib.optionals stdenv.isLinux [ alsa-lib ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
```
