From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Mon, 07 Oct 2024 14:22:25 +0000
Message-ID: <336261.rc1790325465@nixpkgs.nixlore.dev>
In-Reply-To: <336261.patch.5695bf6cfe40@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.patch.5695bf6cfe40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1790325465
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  system ? builtins.currentSystem,
> +
> +  nixpkgs ? null,
> +}:
> +let
> +  nixpkgs' =
> +    if nixpkgs == null then
> +      fetchTarball {

TIL that `fetchTarball` is in the Nix prelude. I'm sad that "what's in the prelude" isn't actually documented anywhere that I can find.
