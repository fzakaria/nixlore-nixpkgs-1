From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Tue, 19 Mar 2024 17:01:35 +0000
Message-ID: <294347.rc1530763497@nixpkgs.nixlore.dev>
In-Reply-To: <294347.rc1526922256@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.rc1526922256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1530763497
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/serapi/default.nix b/pkgs/development/coq-modules/serapi/default.nix
> @@ -71,7 +71,8 @@ in
>            if version == "8.11.0+0.11.1" then version
>            else builtins.replaceStrings [ "+" ] [ "." ] version
>          }.tbz";
> -    sha256 = release."${version}".sha256;
> +    # abort/syntax error will fail package set eval, but throw is "fine"

How exactly is this open to interpretation? Asking sincerely. 

Creating a `meta.XYZ` field introduced a breaking change.
A breaking change in an otherwise completely unrelated piece of code.

How can this possibly differ from

> Rewording it, your meta.eyecandy field broke Nixpkgs.

?
