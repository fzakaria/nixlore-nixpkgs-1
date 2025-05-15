From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Thu, 15 May 2025 20:04:28 +0000
Message-ID: <407434.rc2091881815@nixpkgs.nixlore.dev>
In-Reply-To: <407434.patch.32a9eaae701b@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev> <407434.patch.32a9eaae701b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#discussion_r2091881815
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -871,6 +871,251 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +created with all the dependencies mentioned in the `deno.lock`.
> +This works as follows:
> +1. They are installed using `deno install`.
> +2. All non-reproducible data is pruned.
> +3. The directories `.deno`, `node_modules` and `vendor` are copied to `$out`.
> +4. The output of the FOD is checked against the `denoDepsHash`.
> +5. The output is copied into the build of `buildDenoPackage`, which is not an FOD.
> +6. The dependencies are installed again using `deno install`, this time from the local cache only.

```suggestion
1. They are installed using `deno install`.
1. All non-reproducible data is pruned.
1. The directories `.deno`, `node_modules` and `vendor` are copied to `$out`.
1. The output of the FOD is checked against the `denoDepsHash`.
1. The output is copied into the build of `buildDenoPackage`, which is not an FOD.
1. The dependencies are installed again using `deno install`, this time from the local cache only.
```

This allows re-shuffling lines without additional intervention
