From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update content on dockerTools.buildImage and follow doc conventions
Date: Thu, 11 Jan 2024 15:51:49 +0000
Message-ID: <278956.rc1449061893@nixpkgs.nixlore.dev>
In-Reply-To: <278956.patch.2c9e2b6569d9@nixpkgs.nixlore.dev>
References: <278956@nixpkgs.nixlore.dev> <278956.patch.2c9e2b6569d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278956#discussion_r1449061893
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -36,84 +48,216 @@ buildImage {
> [...]
> +
> +    _Default value:_ `null`.
> +
> +`extraCommands` _optional_
> +
> +: A bash script that will run before the layer created by `buildImage` is finalised.
> +  This is similar to `runAsRoot`, but the script specified in `extraCommands` is **not** run as root, and does not involve creating a VM.
> +  It is simply run as part of building the derivation that outputs the layer created by `buildImage`.

```suggestion
  It is simply run as part of building the derivation that outputs the layer created by `buildImage`.
  
  As an example, to create the file `/foo`, use `extraCommands = "touch foo"`.
```

Or improve the clarity regarding this difference to `runAsRoot`.
