From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Thu, 24 Oct 2024 06:15:43 +0000
Message-ID: <333837.rc1814327482@nixpkgs.nixlore.dev>
In-Reply-To: <333837.r2391396945@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev> <333837.r2391396945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#discussion_r1814327482
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu-rs-full/package.nix b/pkgs/by-name/dm/dmenu-rs-full/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "dmenu-rs";
> +  version = "5.5.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "Shizcow";
> +    repo = "dmenu-rs";
> +    rev = version;

```suggestion
    rev = "refs/tags/${version}";
```

Avoids branch-tag mismatch.
