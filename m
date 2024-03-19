From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Tue, 19 Mar 2024 17:30:11 +0000
Message-ID: <294347.rc1530807105@nixpkgs.nixlore.dev>
In-Reply-To: <294347.rc1526922256@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.rc1526922256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1530807105
X-GitHub-Login: mweinelt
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

I don't consider useful metadata to be eye candy, that's why I'm asking for clarification.

How that relates to the field's relationship to the derivations `src` attribute is the actual question we should be following up.
