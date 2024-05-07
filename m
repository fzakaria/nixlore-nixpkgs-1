From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-surveyor: init at 0.5.4
Date: Tue, 07 May 2024 07:28:48 +0000
Message-ID: <308205.rc1591945089@nixpkgs.nixlore.dev>
In-Reply-To: <308205.patch.9111146e6171@nixpkgs.nixlore.dev>
References: <308205@nixpkgs.nixlore.dev> <308205.patch.9111146e6171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308205#discussion_r1591945089
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nats-surveyor/package.nix b/pkgs/by-name/na/nats-surveyor/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +      generate data for Prometheus. This allows a single exporter
> +      to connect to any NATS server and get an entire picture of
> +      a NATS deployment without requiring extra monitoring
> +      components or sidecars.
> +    '';
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ lblasc ];
> +  };

```suggestion
    mainProgram = "nats-surveyor";
  };
```

> `meta.mainProgram` must be set to the name of the executable which facilitates the primary function or purpose of the package, if there is such an executable in $bin/bin/ (or $out/bin/, if there is no "bin" output).

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

It should be set `meta.mainProgram`.
