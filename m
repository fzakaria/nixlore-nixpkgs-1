From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q5go: init at 2.1.3
Date: Tue, 09 Apr 2024 18:37:50 +0000
Message-ID: <300324.rc1558129236@nixpkgs.nixlore.dev>
In-Reply-To: <300324.patch.ebace4b0e076@nixpkgs.nixlore.dev>
References: <300324@nixpkgs.nixlore.dev> <300324.patch.ebace4b0e076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300324#discussion_r1558129236
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q5/q5go/package.nix b/pkgs/by-name/q5/q5go/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, pkg-config
> +, libsForQt5
> +, autoreconfHook
> +}:
> +
> +stdenv.mkDerivation rec {

`rec` is discouraged now, please use

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
