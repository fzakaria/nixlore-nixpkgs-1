From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: fix build failure on darwin
Date: Fri, 22 Mar 2024 10:29:47 +0000
Message-ID: <297968.rc1535371104@nixpkgs.nixlore.dev>
In-Reply-To: <297968.patch.af60144b41df@nixpkgs.nixlore.dev>
References: <297968@nixpkgs.nixlore.dev> <297968.patch.af60144b41df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297968#discussion_r1535371104
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -56,14 +57,16 @@ buildGoModule rec {
>      dontInstall = true;
>      dontFixup = true;
>      outputHashMode = "recursive";
> -    outputHash = "sha256-QdyXSPshzugkDTJoUrJlHNuhPAyR9gae5Cbk8Q8FSl4=";
> +    outputHash = if stdenv.isLinux then "sha256-3CZgs732c6Z64t2sfWjPAmMFKVTzoolv2TwrbjeRCBA=" else "sha256-NKEajOe9uDZw0MF5leiKBIRH1CHUELRho7gyCa96BO8=";

The if/else here is wrong because we don't just have Linux or Darwin (see `lib.platforms`) even though they're less well-known.

We should either do an if/else if for `stdenv.isLinux`/`stdenv.isDarwin` and throw on else if we're sure that for each Darwin and Linux the hash is the same (please check that then).
The other option would be to specify hashes explicitly per platform:
```
hash = {
  x86_64-linux = "hash1";
  aarch64-darwin = "hash2";
  aarch64-linux = "hash3";
}.${system} or throw "Unsupported system";
```

This has the downside that we'll duplicate hashes for Linuxes though.

In any case, please make sure that we don't allow any platform in `meta.platforms` that's excluded / unsupported here.
