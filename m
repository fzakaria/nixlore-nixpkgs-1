From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-policy-agent: skip tests that require network, enable __darwinAllowLocalNetworking
Date: Fri, 18 Apr 2025 14:12:24 +0000
Message-ID: <394921.rc2050689284@nixpkgs.nixlore.dev>
In-Reply-To: <394921.patch.3baf3c4c6a51@nixpkgs.nixlore.dev>
References: <394921@nixpkgs.nixlore.dev> <394921.patch.3baf3c4c6a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394921#discussion_r2050689284
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
> @@ -12,14 +12,14 @@ assert
> [...]
>    pname = "open-policy-agent";
>    version = "1.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "open-policy-agent";
>      repo = "opa";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

nit
```suggestion
    tag = "v${finalAttrs.version}";
```
