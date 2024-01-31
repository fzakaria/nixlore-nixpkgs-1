From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update environment helpers in dockerTools docs, add fakeNss section
Date: Wed, 31 Jan 2024 10:05:58 +0000
Message-ID: <285223.rc1472589156@nixpkgs.nixlore.dev>
In-Reply-To: <285223.patch.0445c39047e7@nixpkgs.nixlore.dev>
References: <285223@nixpkgs.nixlore.dev> <285223.patch.0445c39047e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285223#discussion_r1472589156
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -902,102 +902,192 @@ The `name` argument is the name of the derivation output, which defaults to `fro
> [...]
> +:::{.example #ex-dockerTools-shadowSetup-buildImage}
> +# Using `dockerTools.shadowSetup` with `dockerTools.buildImage`
>  
> -It provides a `/etc/passwd` and `/etc/group`, containing `root` and `nobody`
> -users and groups.
> +This is an example that shows how to use `shadowSetup` with `dockerTools.buildImage`.
> +Note that the extra script in `runAsRoot` uses `groupadd` and `useradd`, which are binaries provided by the `shadow` package.
> +These binaries are added to the `PATH` because of the `shadowSetup` script.

```suggestion
These binaries are added to the `PATH` by the `shadowSetup` script, but only for the duration of `runAsRoot`.
```
