From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zs: init at 0.4.1
Date: Fri, 03 Nov 2023 17:58:19 +0000
Message-ID: <265245.rc1382039794@nixpkgs.nixlore.dev>
In-Reply-To: <265245.patch.f32f9e80464b@nixpkgs.nixlore.dev>
References: <265245@nixpkgs.nixlore.dev> <265245.patch.f32f9e80464b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265245#discussion_r1382039794
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zs/package.nix b/pkgs/by-name/zs/zs/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "-X=main.Version=${version}"
> +    "-X=main.Commit=${src.rev}"
> +    "-X=main.Build=1970-01-01T00:00:00+00:00"
> +  ];
> +
> +  nativeBuildInputs = [installShellFiles];
> +
> +  postCheck = ''

Seems like `checkPhase` is more popular for `go test`. I know `checkPhase` isn't needed for Rust since it's handled automatically. Not sure about Go.
