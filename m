From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scalafix: 0.10.0 -> 0.12.0
Date: Mon, 08 Apr 2024 20:00:09 +0000
Message-ID: <301909.rc1556374086@nixpkgs.nixlore.dev>
In-Reply-To: <301909.patch.1076af3b622c@nixpkgs.nixlore.dev>
References: <301909@nixpkgs.nixlore.dev> <301909.patch.1076af3b622c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301909#discussion_r1556374086
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scalafix/default.nix b/pkgs/development/tools/scalafix/default.nix
> @@ -1,47 +1,49 @@
> [...]
> +  stdenv,
> +  jre,
> +  coursier,
> +  makeWrapper,
> +  installShellFiles,
> +  setJavaClassPath,
> +}:
> +stdenv.mkDerivation rec {

An alternative here, to make overriding slightly easier, is to use [the function variant](https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes):

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

If you do this you also need to change `pname` to `finalAttrs.pname` below.
