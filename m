From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.trivial: rename NIX_ABORT_ON_WARN to NIXPKGS_ABORT_ON_WARN
Date: Mon, 22 Apr 2024 17:40:13 +0000
Message-ID: <306026.rc1575142368@nixpkgs.nixlore.dev>
In-Reply-To: <306026.patch.7edb2fc1d90c@nixpkgs.nixlore.dev>
References: <306026@nixpkgs.nixlore.dev> <306026.patch.7edb2fc1d90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306026#discussion_r1575142368
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -12,7 +12,20 @@ let
> [...]
> +
> +  # We have to use builtins here in place of lib.warn, as otherwise its
> +  # definition would depend on itself. Further, we do not want this to
> +  # actually abort even if NIX_ABORT_ON_WARN is set, as otherwise legacy
> +  # uses of this variable would immediately result in an unrecoverable
> +  # error where there should be a deprecation warning.
> +  printDeprecationWarning =
> +    if builtins.getEnv "NIX_ABORT_ON_WARN" != "" then

```suggestion
    if lib.isInOldestRelease 2405 && builtins.getEnv "NIX_ABORT_ON_WARN" != "" then
```

This needs some code rearranging or inlining to get working without infinite recursion, but this makes sure that there's a transition period where stable third party projects can switch to `NIXPKGS_ABORT_ON_WARN` without warnings for end-users.
