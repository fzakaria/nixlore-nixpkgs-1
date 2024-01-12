From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: init at 0-unstable-2024-01-17
Date: Fri, 12 Jan 2024 22:42:53 +0000
Message-ID: <266339.rc1450989810@nixpkgs.nixlore.dev>
In-Reply-To: <266339.patch.7d758e356c08@nixpkgs.nixlore.dev>
References: <266339@nixpkgs.nixlore.dev> <266339.patch.7d758e356c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266339#discussion_r1450989810
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    }/bin/cosmic-session"
> +    substituteInPlace data/start-cosmic --replace '/usr/bin/dbus-run-session' "${dbus}/bin/dbus-run-session"
> +    #TODO: should be doable with a session dir variable
> +        substituteInPlace data/cosmic.desktop --replace '/usr/bin/start-cosmic' "$out/bin/start-cosmic"
> +  '';
> +
> +  nativeBuildInputs = [ just ];
> +  buildInputs = [ ];

```suggestion
```

Please exclude these when they are empty (same for other dep types like `depsBuildBuild`, `depsBuildTarget`, `depsTargetTarget`, etc. which you already had excluded here)
