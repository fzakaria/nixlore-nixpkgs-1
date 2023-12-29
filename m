From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-vault-plugin: fix version output
Date: Fri, 29 Dec 2023 21:50:21 +0000
Message-ID: <270985.rc1438420120@nixpkgs.nixlore.dev>
In-Reply-To: <270985.rc1436608359@nixpkgs.nixlore.dev>
References: <270985@nixpkgs.nixlore.dev> <270985.rc1436608359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270985#discussion_r1438420120
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/argocd-vault-plugin/default.nix b/pkgs/tools/security/argocd-vault-plugin/default.nix
> @@ -13,9 +18,23 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-0PrGrcS8Gx0cVImGrlmXlycFgWCTLjg2ISi0OhYoPpw=";
>  
> +  ldflags = [
> +    "-X=github.com/argoproj-labs/argocd-vault-plugin/version.Version=v${version}"
> +    "-X=github.com/argoproj-labs/argocd-vault-plugin/version.BuildDate=1970-01-01T00:00:00Z"

`1970-01-01T00:00:00Z` is the [Unix epoch](https://en.wikipedia.org/wiki/Unix_time), it is the "zero" of Unix time basically.


`builtins.currentTime` is [impure](https://nixos.org/manual/nix/unstable/command-ref/conf-file#conf-pure-eval), using it would result in non-[reproducible builds](https://reproducible-builds.org/)
