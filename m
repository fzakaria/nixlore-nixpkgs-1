From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Avoid allocating intermediate attrset when checking meta validity
Date: Fri, 24 Nov 2023 09:08:38 +0000
Message-ID: <269546.rc1404109621@nixpkgs.nixlore.dev>
In-Reply-To: <269546.rc1404102248@nixpkgs.nixlore.dev>
References: <269546@nixpkgs.nixlore.dev> <269546.rc1404102248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269546#discussion_r1404109621
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -440,16 +440,21 @@ let
> [...]
> +          if valid == "no" then (
> +            handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; }
> +          )
> +          else if valid == "warn" then (
> +            handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; }
> +          )
> +          else if valid == "yes" then true
> +          else "Unknown validitiy: '${valid}'"

Previously the code would fail, and so now it should too. Yes the error message is better.

From a types perspective, this code either returns `true` or throws an error. Returning a string here instead would be a type error.
