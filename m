From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coredns: 1.11.3 -> 1.12.1
Date: Sun, 20 Apr 2025 15:37:14 +0000
Message-ID: <400104.rc2051751247@nixpkgs.nixlore.dev>
In-Reply-To: <400104.patch.d79499bfffe3@nixpkgs.nixlore.dev>
References: <400104@nixpkgs.nixlore.dev> <400104.patch.d79499bfffe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400104#discussion_r2051751247
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
> @@ -103,15 +104,22 @@ buildGoModule rec {
> [...]
> +        ;
> +    in
> +    {
> +      homepage = "https://coredns.io";
> +      description = "DNS server that runs middleware";
> +      mainProgram = "coredns";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [

```suggestion
      license = lib.licenses.asl20;
      maintainers = with lib.maintainers; [
```
This is easier.
