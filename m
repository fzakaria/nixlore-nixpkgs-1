From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Sun, 28 Jul 2024 20:20:12 +0000
Message-ID: <326383.rc1694317990@nixpkgs.nixlore.dev>
In-Reply-To: <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1694317990
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,92 @@
> [...]
> +{
> +  substituteAll,
> +  bash,
> +  hello,
> +}:
> +substituteAll {
> +  src = ./say-goodbye.sh;
> +  inherit bash hello;

It's kind of ill advised to specify environment variable at the top-level, the user could get unexpected results, when accidentially choosing a name that clashes with one of the mkDerivation arguments.
```suggestion
  env = {
    inherit bash hello;
    greeting = "goodbye";
  };
```
