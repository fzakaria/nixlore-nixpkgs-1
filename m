From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nps: init at 0.2.9
Date: Sat, 08 Feb 2025 10:04:22 +0000
Message-ID: <376969.rc1947555720@nixpkgs.nixlore.dev>
In-Reply-To: <376969.patch.cd243f587417@nixpkgs.nixlore.dev>
References: <376969@nixpkgs.nixlore.dev> <376969.patch.cd243f587417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376969#discussion_r1947555720
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/nps/package.nix b/pkgs/by-name/np/nps/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "OleMussmann";
> +    repo = "nps";
> +    tag = "v${version}";
> +    hash = "sha256-q/PkigsNAI7MCmeDFBMGuZJFXVL95pQCNOVhNvBH9dc=";
> +  };
> +
> +  cargoHash = "sha256-o+H7Dv8BH2cBqSiXCIYUveAL9KS5A0cbBI3E2Q9Thag=";

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "sha256-MThyvhzZXRM4l0K8csLDldMVKiDxKZ5EIFATGVpGpVc=";
```
We are moving to our new cargo fetcher nixpkgs-wide.
