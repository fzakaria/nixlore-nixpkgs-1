From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {influxdb, influxdb2}: update to fix build on Rust 1.78
Date: Sat, 15 Jun 2024 05:04:39 +0000
Message-ID: <319969.rc1640759610@nixpkgs.nixlore.dev>
In-Reply-To: <319969.patch.d7aecd3cb007@nixpkgs.nixlore.dev>
References: <319969@nixpkgs.nixlore.dev> <319969.patch.d7aecd3cb007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319969#discussion_r1640759610
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -36,21 +36,20 @@ let
> [...]
> +      hash = "sha256-XHT/+JMu5q1cPjZT2x/OKEPgxFJcnjrQKqn8w9/Mb3s=";
>      };
>      patches = [
> -      # Fix build with recent rust versions
> +      # Fix build on Rust 1.78 (included after v0.195.0)
>        (fetchpatch {
> -        url = "https://github.com/influxdata/flux/commit/6dc8054cfeec4b65b5c7ae786d633240868b8589.patch";
> +        url = "https://github.com/influxdata/flux/pull/5484.patch";

commit hashes are preferred to PR #s for stability
```suggestion
        url = "https://github.com/influxdata/flux/commit/68c831c40b396f0274f6a9f97d77707c39970b02.patch";
```
