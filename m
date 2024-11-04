From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: revise Darwin SDK documentation
Date: Mon, 04 Nov 2024 07:18:53 +0000
Message-ID: <353439.rc1827274866@nixpkgs.nixlore.dev>
In-Reply-To: <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
References: <353439@nixpkgs.nixlore.dev> <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353439#discussion_r1827274866
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -59,79 +57,59 @@ Some common issues when packaging software for Darwin:
> [...]
> +- Put it in `depsTargetTargetPropagated` when your compiler is expected to be added to `nativeBuildInputs`. That will ensure the SDK is effectively part of the target derivation’s `buildInputs`.
> +- If your compiler uses a hook, put it in the hook’s `depsTargetTargetPropagated` instead. The effect should be the same as the above.
> +- If your package uses the builder pattern, update your builder to add the SDK to the derivation’s `buildInputs`.
> +
> +#### What is a “deployment target” (or minimum version)?
>  
> -- When a package indicates a minimum supported version, also called the deployment target, you can set it in your derivation using `darwinMinVersionHook`. If you need to set a minimum version higher than the default SDK, you should also add the corresponding SDK to your `buildInputs`.
> +The “deployment target” refers to the minimum version that is expected to run an application. In most cases, the default is fine, and you don’t have to do anything else. If you’re not sure, don’t do anything, and that will probably be fine.

```suggestion
The “deployment target” refers to the minimum macOS version that is expected to run an application. In most cases, the default is fine, and you don’t have to do anything else. If you’re not sure, don’t do anything, and that will probably be fine.
```
