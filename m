From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yq-go: clean up & 4.45.4 -> 4.46.1
Date: Thu, 10 Jul 2025 15:29:56 +0000
Message-ID: <423943.rc2198070084@nixpkgs.nixlore.dev>
In-Reply-To: <423943.patch.a3932b626d4c@nixpkgs.nixlore.dev>
References: <423943@nixpkgs.nixlore.dev> <423943.patch.a3932b626d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423943#discussion_r2198070084
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yq/yq-go/package.nix b/pkgs/by-name/yq/yq-go/package.nix
> @@ -30,17 +30,20 @@ buildGoModule (finalAttrs: {
> [...]
> -  passthru.tests = {
> -    simple = runCommand "${finalAttrs.pname}-test" { } ''
> -      echo "test: 1" | ${yq-go}/bin/yq eval -j > $out
> -      [ "$(cat $out | tr -d $'\n ')" = '{"test":1}' ]
> -    '';
> +  passthru = {
> +    tests = {
> +      simple = runCommand "${finalAttrs.pname}-test" { } ''

I think you could hard code this to `"yg-go-test"`.
