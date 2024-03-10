From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add openfga package
Date: Sun, 10 Mar 2024 17:47:59 +0000
Message-ID: <294367.rc1518919534@nixpkgs.nixlore.dev>
In-Reply-To: <294367.patch.2302a3b07e66@nixpkgs.nixlore.dev>
References: <294367@nixpkgs.nixlore.dev> <294367.patch.2302a3b07e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294367#discussion_r1518919534
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "openfga";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-lqAoIOnizfvZm/NjGeinXzoci+ykmzdFtLDGeNoi97c=";
> +  };
> +
> +  vendorHash = "sha256-vUfyo7/mapAzNs6RV+GVj5gOPEpMypNNIkoUgnBYTjA=";
> +

```suggestion
  subPackages = [ "./cmd/openfga" ];

  ldflags = [ "-s" "-w" "-X github.com/openfga/openfga/internal/build.Version=${version}" ];
```
