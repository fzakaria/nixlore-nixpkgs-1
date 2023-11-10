From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: 10.3.3 -> 10.4
Date: Fri, 10 Nov 2023 00:35:59 +0000
Message-ID: <261924.rc1388735922@nixpkgs.nixlore.dev>
In-Reply-To: <261924.patch.d1ef3d7089cf@nixpkgs.nixlore.dev>
References: <261924@nixpkgs.nixlore.dev> <261924.patch.d1ef3d7089cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261924#discussion_r1388735922
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -116,13 +99,19 @@ in stdenv.mkDerivation {
> [...]
> -  postPatch = fixProtoc;
> +  patches = [
> +    ./0001-Use-protobuf-gradle-plugin.patch
> +    (fetchurl {
> +      name = "0002-remove-executable-bit.patch";
> +      url = "https://github.com/NationalSecurityAgency/ghidra/commit/e2a945624b74e5d42dc85e9c1f992315dd154db1.patch";
> +      sha256 = "sha256-DUePl8sZOhouivkrOkRzg4pmnglTxE9FVOxozvfhfPc=";
> +    })

Like you discovered, it seems like `fetchpatch` has [issues](https://github.com/NixOS/nixpkgs/issues/266556), and fetchurl is indeed the way to go. To minimize the chance of unreproducibility however i think we should use the `diff` version instead.

```suggestion
    # we use fetchurl since the fetchpatch normalization strips the whole diff
    # https://github.com/NixOS/nixpkgs/issues/266556
    (fetchurl {
      name = "0002-remove-executable-bit.patch";
      url = "https://github.com/NationalSecurityAgency/ghidra/commit/e2a945624b74e5d42dc85e9c1f992315dd154db1.diff";
      hash = "sha256-something";
    })
```
