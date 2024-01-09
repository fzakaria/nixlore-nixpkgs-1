From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Tue, 09 Jan 2024 13:00:51 +0000
Message-ID: <278522.rc1446064357@nixpkgs.nixlore.dev>
In-Reply-To: <278522.rc1445099013@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.rc1445099013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1446064357
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -232,6 +232,30 @@ in {
> [...]
> +     This is different than pkgs.path in the case of flakes-based nixpkgs,
> +     since pkgs.path is a path to nixpkgs without derivation context, and thus
> +     its usage typically, undesirably, results in copying this nixpkgs.
> +
> +     See: https://github.com/NixOS/nix/issues/5868
> +          https://github.com/NixOS/nix/issues/9428
> +  */
> +  selfPath = if lib.trivial.inPureEvalMode || !(lib.strings.isStorePath (toString ../.))

Yeah, that sounds like an excellent plan, changed.
