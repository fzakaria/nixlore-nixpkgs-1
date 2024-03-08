From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add openfga package
Date: Fri, 08 Mar 2024 23:38:20 +0000
Message-ID: <294367.rc1518412975@nixpkgs.nixlore.dev>
In-Reply-To: <294367.patch.2302a3b07e66@nixpkgs.nixlore.dev>
References: <294367@nixpkgs.nixlore.dev> <294367.patch.2302a3b07e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294367#discussion_r1518412975
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    license = licenses.asl20;
> +    mainProgram = "openfga";
> +    maintainers = with maintainers; [ mjarosie ];
> +  };
> +
> +  buildPhase = ''
> +    go build -o $out/openfga ./cmd/openfga
> +  '';

```suggestion
  buildPhase = ''
    runHook preInstall
    go build -o $out/openfga ./cmd/openfga
    runHook postInstall
  '';
```

when overriding phases, you need to run their hooks manually.
