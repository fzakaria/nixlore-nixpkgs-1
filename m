From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add kplex v1.4
Date: Fri, 19 Jan 2024 00:53:48 +0000
Message-ID: <280084.rc1458157836@nixpkgs.nixlore.dev>
In-Reply-To: <280084.patch.55961341e39e@nixpkgs.nixlore.dev>
References: <280084@nixpkgs.nixlore.dev> <280084.patch.55961341e39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280084#discussion_r1458157836
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kp/kplex/package.nix b/pkgs/by-name/kp/kplex/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "kplex";
> +  version = "1.4";
> +  src = fetchFromGitHub {
> +    owner = "stripydog";
> +    repo =  "kplex";
> +    rev = "v${version}";

Consider using the `finalAttrs` pattern. It makes it a bit easier to override the package. (You'll have to add the last parenthesis as well)

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "kplex";
  version = "1.4";
  src = fetchFromGitHub {
    owner = "stripydog";
    repo =  "kplex";
    rev = "v${finalAttrs.version}";
```
