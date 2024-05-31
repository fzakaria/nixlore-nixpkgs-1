From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/release-notes: Add section on `lib`
Date: Fri, 31 May 2024 16:33:52 +0000
Message-ID: <316207.rc1622684849@nixpkgs.nixlore.dev>
In-Reply-To: <316207.patch.2906c6953474@nixpkgs.nixlore.dev>
References: <316207@nixpkgs.nixlore.dev> <316207.patch.2906c6953474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316207#discussion_r1622684849
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -752,3 +752,51 @@ Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` for Pi
> [...]
> +  - `types.nonEmptyListOf`: A non-empty list
> +- Improved types:
> +  - `types.uniq`/`unique` now check the wrapped type
> +
> +### Deprecations {#sec-release-24.05-lib-deprecations}
> +
> +- [`lib.options.mdDoc`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.options.mdDoc) is obsolete and now emits a warning. The core ecosystem has completely migrated to markdown, so marking markdown as markdown is redundant.
> +- `lib.evalOptionValue` is now more explicitly marked as internal and its external use is deprecated. If your use case isn't covered by non-deprecated functions, we'd like to know more and perhaps support your use case well. In this case please open an issue in https://github.com/nixos/nixpkgs/issues/.

```suggestion
```

It's more like we made `lib.modules.evalOptionValue` public, mostly because we need it in the `modules` library, whereas `lib.evalOptionValue` is still deprecated.
I don't know if this is worth announcing.
