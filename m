From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Chainsaw
Date: Wed, 28 Feb 2024 05:30:26 +0000
Message-ID: <291892.rc1505382531@nixpkgs.nixlore.dev>
In-Reply-To: <291892.patch.303015c2f807@nixpkgs.nixlore.dev>
References: <291892@nixpkgs.nixlore.dev> <291892.patch.303015c2f807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291892#discussion_r1505382531
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildTime=1970-01-01_00:00:00"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Chainsaw is a tool developed to run end to end tests in Kubernetes clusters.";
> +    homepage = "https://github.com/kyverno/chainsaw";
> +    changelog = "https://github.com/kyverno/chainsaw/releases/tag/v${finalAttrs.version}";
> +    license = licenses.asl20;

Adding a long description could be helpful too and _if_ there is an appropriate place for listing adopters it could be this.

I'd avoid directly listing individual adopters in this package and would link to the project's [`ADOPTERS.md`](https://github.com/kyverno/chainsaw/blob/main/ADOPTERS.md) file. That said I'm not (yet?) convinced there is use for such kind of "advertising" within a nix package.

What is your motivation to include it, @Sanskarzz? If you could find/provide examples of other nix packages somehow including adopters that might be helpful.
```suggestion
    license = licenses.asl20;
    longDescription = ''
      Kubernetes policy engine and CNCF project that has the ability to
      validate, mutate, generate, and clean-up resources plus verify OCI container
      images for supply chain security guarantees.
    '';
```
