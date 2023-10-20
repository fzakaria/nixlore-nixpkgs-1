From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firewalk: init at 5.0
Date: Fri, 20 Oct 2023 14:42:43 +0000
Message-ID: <261547.rc1367072317@nixpkgs.nixlore.dev>
In-Reply-To: <261547.patch.9873a6d4548f@nixpkgs.nixlore.dev>
References: <261547@nixpkgs.nixlore.dev> <261547.patch.9873a6d4548f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261547#discussion_r1367072317
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firewalk/package.nix b/pkgs/by-name/fi/firewalk/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "firewalk";
> +  version = "5.0";
> +
> +  src = fetchurl {
> +    url = "https://salsa.debian.org/pkg-security-team/firewalk/-/archive/upstream/5.0/firewalk-upstream-5.0.tar.gz";

Parameterize `version` here.


```suggestion
    url = "https://salsa.debian.org/pkg-security-team/firewalk/-/archive/upstream/${finalAttrs.version}/firewalk-upstream-${finalAttrs.version}.tar.gz";
```
