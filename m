From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pulumi: 3.122.0 -> 3.152.0
Date: Sun, 23 Feb 2025 17:06:31 +0000
Message-ID: <382594.rc1966836879@nixpkgs.nixlore.dev>
In-Reply-To: <382594.rc1966510211@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev> <382594.rc1966510211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594#discussion_r1966836879
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix
> @@ -3,27 +3,43 @@
> [...]
> -buildGoModule rec {
> -  pname = "pulumi-language-go";
> +let
>    inherit (pulumi) version src;
> +in
> +buildGoModule {
> +  pname = "pulumi-language-go";
> +  inherit version src;

I usually avoid both `rec` and `with` because it’s not obvious from the first glance where these variables come from (i.e. I can’t just grep for `let` declaration), though it’s mostly an issue with nested `rec`/`with`. Let’s keep `rec` in this case to reduce the diff. So marking this as resolved.
