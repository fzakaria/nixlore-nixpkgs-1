From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocsp-server: 0.4.1 -> 0.6.0
Date: Thu, 12 Jun 2025 22:02:55 +0000
Message-ID: <416092.rc2143734004@nixpkgs.nixlore.dev>
In-Reply-To: <416092.patch.510b526f3ca5@nixpkgs.nixlore.dev>
References: <416092@nixpkgs.nixlore.dev> <416092.patch.510b526f3ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416092#discussion_r2143734004
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocsp-server/package.nix b/pkgs/by-name/oc/ocsp-server/package.nix
> @@ -15,26 +16,33 @@
> [...]
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-RFrm2dtjJ2VvOg8ee54ps8MuWgsV0kd9rhpzOFTem2k=";
> +  cargoHash = "sha256-qaDnMbAQA5c8Nim28HAN9QB1cxfBRaFAy8xh41Iekds=";
> +
> +  # Skip this test because need DB to try.
> +  checkFlags = [
> +    "--skip=test::checkconfig"

```suggestion
  checkFlags = [
    # Requires database access
    "--skip=test::checkconfig"
```
