From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Sun, 19 Jan 2025 22:50:22 +0000
Message-ID: <296769.rc1921650403@nixpkgs.nixlore.dev>
In-Reply-To: <296769.patch.7f61ae866b9e@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev> <296769.patch.7f61ae866b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769#discussion_r1921650403
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -301,7 +301,26 @@ rec {
> [...]
> +
> +            To illustrate, a dependency `foo` can be retrieved with:
> +            { mkPackage }: mkPackage ({ layers, foo }: [
> +              ...
> +            ])
> +          ''
> +        else
> +          f allArgs

This avoids adding the second fixpoint (`callPackage`/`makeOverridable`/`.override`).

I should say that this is an overly broad interpretation of fixpoint, but a recursion is definitely there, so I'll just use the term. (even if `result` isn't passed back to `makeOverridable`'s `f`, the overriding dynamics are equally problematic)
