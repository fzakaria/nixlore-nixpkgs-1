From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: add juliusfreudenberger; teleport_15: 15.4.21 -> 15.4.26, teleport_16: 16.4.6 -> 16.4.14
Date: Fri, 31 Jan 2025 12:45:58 +0000
Message-ID: <376749.rc1937223141@nixpkgs.nixlore.dev>
In-Reply-To: <376749.patch.4b9484816d0a@nixpkgs.nixlore.dev>
References: <376749@nixpkgs.nixlore.dev> <376749.patch.4b9484816d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376749#discussion_r1937223141
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
> @@ -116,6 +117,14 @@ let
>            ]
>        );
>  
> +    patches = lib.optional (lib.versionAtLeast version "16") [
> +      (fetchpatch {
> +        name = "disable-wasm-opt-for-ironrdp.patch";
> +        url = "https://github.com/gravitational/teleport/commit/994890fb05360b166afd981312345a4cf01bc422.patch?full_index=1";
> +        sha256 = "sha256-Y5SVIUQsfi5qI28x5ccoRkBjpdpeYn0mQk8sLO644xo=";

```suggestion
        hash = "sha256-Y5SVIUQsfi5qI28x5ccoRkBjpdpeYn0mQk8sLO644xo=";
```
See https://github.com/NixOS/nixpkgs/issues/325892
