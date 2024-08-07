From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqruff: init at 0.11.0
Date: Wed, 07 Aug 2024 12:14:40 +0000
Message-ID: <332976.rc1706895666@nixpkgs.nixlore.dev>
In-Reply-To: <332976.patch.8c98ec9aab22@nixpkgs.nixlore.dev>
References: <332976@nixpkgs.nixlore.dev> <332976.patch.8c98ec9aab22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332976#discussion_r1706895666
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +, fetchurl
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "sqruff";
> +  version = "0.11.0";
> +  src = fetchurl {
> +    url = "https://github.com/quarylabs/sqruff/releases/download/v0.11.0/sqruff-linux-x86_64-musl.tar.gz";

```suggestion
stdenvNoCC.mkDerivation rec {
  pname = "sqruff";
  version = "0.11.0";
  src = fetchurl {
    url = "https://github.com/quarylabs/sqruff/releases/download/v${version}/sqruff-linux-x86_64-musl.tar.gz";
```
