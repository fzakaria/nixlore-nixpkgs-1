From: "Sanskarzz" <Sanskarzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Fri, 01 Mar 2024 19:46:39 +0000
Message-ID: <292144.rc1509460817@nixpkgs.nixlore.dev>
In-Reply-To: <292144.rc1508565667@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev> <292144.rc1508565667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#discussion_r1509460817
X-GitHub-Login: Sanskarzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ldflags = [
> +    "-s" "-w"
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildVersion=v${version}"
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildHash=${version}"
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildTime=1970-01-01_00:00:00"
> +  ];
> +
> +  meta = with lib; {

To clarify in [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/kyverno/default.nix) kyverno nix package the maintainer not used "doCheck = false" it also requires kubernetes cluster . i think the error is not related to require kubernetes cluster
