From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Wed, 28 Feb 2024 20:05:56 +0000
Message-ID: <292144.rc1506578933@nixpkgs.nixlore.dev>
In-Reply-To: <292144.patch.a53c538ea810@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev> <292144.patch.a53c538ea810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#discussion_r1506578933
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "-s" "-w"
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildVersion=v${version}"
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildHash=${version}"
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildTime=1970-01-01_00:00:00"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Chainsaw is a tool developed to run end-to-end tests in Kubernetes clusters.";

```suggestion
    description = "Chainsaw is a tool developed to run end-to-end tests in Kubernetes clusters.";
    longDescription = ''
      Kubernetes policy engine and CNCF project that has the ability to
      validate, mutate, generate, and clean-up resources plus verify OCI container
      images for supply chain security guarantees.
    '';
```
