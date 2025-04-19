From: "biodranik" <biodranik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Sat, 19 Apr 2025 08:31:45 +0000
Message-ID: <394444.rc2051431020@nixpkgs.nixlore.dev>
In-Reply-To: <394444.rc2051416308@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev> <394444.rc2051416308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#discussion_r2051431020
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -50,11 +50,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      + lib.optionalString qt5UI "-qt5UI";
> -  version = "3.31.6";
> +  version = "4.0.1";
>  
>    src = fetchurl {
>      url = "https://cmake.org/files/v${lib.versions.majorMinor finalAttrs.version}/cmake-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-ZTQn8PUBR1Cq//InJ/sqpgxscyypGAjPt4ziLd2eVfA=";
> +    hash = lib.fakeHash;

Thanks! How to "see how it crashes"? Which command should be used to test if the change works locally?

Also, any ideas why it fails [like this](https://github.com/NixOS/nixpkgs/actions/runs/14546787010/job/40813228286#step:4:791)? Is it because of the fakeHash?
```
… while evaluating attribute 'src' of derivation 'cmake-minimal-4.0.1'
         at /nix/store/m5rpfz1c0iqjsn3r9d4j1g96g0xr5viq-source/pkgs/by-name/cm/cmake/package.nix:55:3:
           54|
           55|   src = fetchurl {
             |   ^
           56|     url = "[https://cmake.org/files/v${lib.versions.majorMinor](https://cmake.org/files/v$%7Blib.versions.majorMinor) finalAttrs.version}/cmake-${finalAttrs.version}.tar.gz";

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'cmake-4.0.1.tar.gz'
         whose name attribute is located at /nix/store/m5rpfz1c0iqjsn3r9d4j1g96g0xr5viq-source/pkgs/stdenv/generic/make-derivation.nix:439:13

       … while evaluating attribute 'SSL_CERT_FILE' of derivation 'cmake-4.0.1.tar.gz'
         at /nix/store/m5rpfz1c0iqjsn3r9d4j1g96g0xr5viq-source/pkgs/build-support/fetchurl/default.nix:232:5:
          231|     # needed to access the resource
          232|     SSL_CERT_FILE =
             |     ^
          233|       if

       … while evaluating a path segment
         at /nix/store/m5rpfz1c0iqjsn3r9d4j1g96g0xr5viq-source/pkgs/build-support/fetchurl/default.nix:242:10:
          241|       then
          242|         "${cacert}/etc/ssl/certs/ca-bundle.crt"
             |          ^
          243|       else

       error: cannot coerce null to a string: null
```
