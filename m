From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: use upstream version for reflex-dom(-core)
Date: Fri, 17 Jan 2025 13:24:40 +0000
Message-ID: <374457.rc1920188354@nixpkgs.nixlore.dev>
In-Reply-To: <374457.patch.e799aec1a509@nixpkgs.nixlore.dev>
References: <374457@nixpkgs.nixlore.dev> <374457.patch.e799aec1a509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374457#discussion_r1920188354
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1601,48 +1601,32 @@ self: super: {
> [...]
> +      useUpstream = subdir: assert super.reflex-dom-core.version == "0.8.1.0" && super.reflex-dom.version == "0.6.3.1" ;
> +        overrideSrc rec {
> +          version = "0.8.1.1";
> +          src = (pkgs.fetchFromGitHub {
> +            owner = "reflex-frp";
> +            repo = "reflex-dom";
> +            rev = "reflex-dom-0.6.3.2";
> +            hash = "sha256-n72NIoxxL/t4vbrZA2apo1ena0VzMDW1seoi1y1/qHY=";

I'm getting a different hash here locally, maybe you have a stale store path?
