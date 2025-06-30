From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Mon, 30 Jun 2025 17:32:29 +0000
Message-ID: <412029.rc2175573951@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2175573951
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json2kdl/package.nix b/pkgs/by-name/js/json2kdl/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "json2kdl";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "AgathaSorceress";
> +    repo = pname;

`repo = pname` is an anti-pattern. Those happen to be the same, but they are two semantically different *things*. The repo name, and the package name.

There's ongoing effort elsewhere to clean those up, so let's not introduce new instances.

```suggestion
    repo = "json2kdl";
```
