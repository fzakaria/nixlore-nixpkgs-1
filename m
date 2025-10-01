From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/hocon: types refactoring
Date: Wed, 01 Oct 2025 15:18:02 +0000
Message-ID: <422474.rc2394988289@nixpkgs.nixlore.dev>
In-Reply-To: <422474.patch.bee7871f9808@nixpkgs.nixlore.dev>
References: <422474@nixpkgs.nixlore.dev> <422474.patch.bee7871f9808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422474#discussion_r2394988289
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/hocon/default.nix b/pkgs/pkgs-lib/formats/hocon/default.nix
> @@ -97,36 +97,52 @@ in
> [...]
> +            nullOr (oneOf [
> +              bool
> +              int
> +              float
> +              str
> +              path
> +              (attrsOf valueType)
> +              (listOf valueType)

Does this modify the error message if you were to do a non-include value in a list of includes? I'm guessing it would no longer be catched during typechecking?
