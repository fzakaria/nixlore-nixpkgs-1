From: "Goorzhel" <Goorzhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add `registries` option
Date: Tue, 07 May 2024 03:22:24 +0000
Message-ID: <292023.rc1591764832@nixpkgs.nixlore.dev>
In-Reply-To: <292023.rc1590676903@nixpkgs.nixlore.dev>
References: <292023@nixpkgs.nixlore.dev> <292023.rc1590676903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292023#discussion_r1591764832
X-GitHub-Login: Goorzhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -114,6 +115,26 @@ in
> [...]
> +      type = types.nullOr yaml.type;
> +      default = null;
> +      example = {
> +        mirrors."docker.io".endpoint = ["https://registry.example.com:5000"];
> +        configs."registry.example.com:5000" = {
> +          auth = {
> +            username = "";
> +            password = "";

D'oh.

I'll need time to come up with a solution for this. It will likely involve a layer of indirection—e.g. [a shell script](https://github.com/NixOS/nixpkgs/blob/27c13997bf450a01219899f5a83bd6ffbfc70d3c/nixos/modules/services/matrix/mjolnir.nix#L60-L62)—and decomposition of this option into its constituent parts, `configs`, `mirrors`, `configs.*.auth`, `configs.*.auth.passwordFile`, and so on.
