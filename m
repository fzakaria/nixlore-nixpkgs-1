From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpaBuild: allow nix unstable version format
Date: Sun, 02 Jun 2024 20:59:09 +0000
Message-ID: <316726.rc1623651901@nixpkgs.nixlore.dev>
In-Reply-To: <316726.patch.ee46aa8a13bf@nixpkgs.nixlore.dev>
References: <316726@nixpkgs.nixlore.dev> <316726.patch.ee46aa8a13bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316726#discussion_r1623651901
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/melpa.nix b/pkgs/build-support/emacs/melpa.nix
> @@ -71,6 +76,18 @@ genericBuild ({
>  
>    inherit packageBuild commit ename recipe;
>  
> +  melpaVersion =
> +    let
> +      parsed = lib.flip builtins.match version
> +        "^.*-unstable-([[:digit:]]{4})-([[:digit:]]{2})-([[:digit:]]{2})$";
> +      unstableVersionInNixFormat = parsed != null; # heuristics

```suggestion
  melpaVersion =
    let
      # Matches <version>-unstable-YYYY-MM-DD format
      parsed = lib.flip builtins.match version
        "^.*-unstable-([[:digit:]]{4})-([[:digit:]]{2})-([[:digit:]]{2})$";
      unstableVersionInNixFormat = parsed != null;
```
