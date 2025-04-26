From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.copilot: 0.1.27->0.2.0
Date: Sat, 26 Apr 2025 08:07:19 +0000
Message-ID: <401943.rc2061219806@nixpkgs.nixlore.dev>
In-Reply-To: <401943.patch.75a259acd186@nixpkgs.nixlore.dev>
References: <401943@nixpkgs.nixlore.dev> <401943.patch.75a259acd186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401943#discussion_r2061219806
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
> @@ -4,48 +4,37 @@
> [...]
> +  version = "0.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "copilot-emacs";
>      repo = "copilot.el";
> -    rev = "c5dfa99f05878db5e6a6a378dc7ed09f11e803d4";
> -    sha256 = "sha256-FzI08AW7a7AleEM7kSQ8LsWsDYID8SW1SmSN6/mIB/A=";
> +    rev = "v0.2.0";

`melpaBuild` supports `finalAttrs` so we can do this:

```suggestion
    rev = "v" + finalAttrs.version;
```
