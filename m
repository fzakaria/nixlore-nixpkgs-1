From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-policy-agent: skip tests that require network, enable __darwinAllowLocalNetworking
Date: Mon, 31 Mar 2025 19:40:15 +0000
Message-ID: <394921.rc2021664465@nixpkgs.nixlore.dev>
In-Reply-To: <394921.rc2021070513@nixpkgs.nixlore.dev>
References: <394921@nixpkgs.nixlore.dev> <394921.rc2021070513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394921#discussion_r2021664465
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
> @@ -43,9 +43,14 @@ buildGoModule rec {
> [...]
>    );
>  
> -  checkFlags = lib.optionals (!enableWasmEval) [
> -    "-skip=TestRegoTargetWasmAndTargetPluginDisablesIndexingTopdownStages"
> -  ];
> +  checkFlags =
> +    [
> +      # Skip tests that requires network, not available in the nix sandbox

Shouldn't this skip be darwin-only?
