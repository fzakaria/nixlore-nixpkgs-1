From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Wed, 04 Dec 2024 14:00:16 +0000
Message-ID: <359718.rc1869581741@nixpkgs.nixlore.dev>
In-Reply-To: <359718.patch.70d60751810a@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.patch.70d60751810a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1869581741
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
> @@ -0,0 +1,218 @@
> [...]
> +    google-cloud-bigquery
> +    google-cloud-resource-manager
> +    shapely
> +  ] ++ google-api-core.optional-dependencies.grpc;
> +
> +  optional-dependencies = rec {
> +
> +    profiler-deps = [

```suggestion
    cloud-profiler = [
```
Please correspond to the key in `extras_require`.
https://github.com/googleapis/python-aiplatform/blob/0160d4928e6e1a254a2e594216ae67abf83c7a47/setup.py#L257-L280

Same for other optional dependencies.
