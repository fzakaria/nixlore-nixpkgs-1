From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchhg: use `lib.extendMkDerivation` and support `<pkg>.overrideAttrs`
Date: Tue, 08 Jul 2025 19:41:52 +0000
Message-ID: <423539.rc2193314622@nixpkgs.nixlore.dev>
In-Reply-To: <423539.patch.34a5b1eb2312@nixpkgs.nixlore.dev>
References: <423539@nixpkgs.nixlore.dev> <423539.patch.34a5b1eb2312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423539#discussion_r2193314622
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
> @@ -3,39 +3,48 @@
> [...]
> -    subrepoClause = lib.optionalString fetchSubrepos "S";
> +      outputHashAlgo = if finalAttrs.hash != null && finalAttrs.hash != "" then null else "sha256";
> +      outputHashMode = "recursive";
> +      outputHash =
> +        lib.throwIf (finalAttrs.hash != null && sha256 != null) "Only one of sha256 or hash can be set"
> +          (
> +            if finalAttrs.hash != null then
> +              hash

So here's the problem:

```suggestion
              finalAttrs.hash
```
