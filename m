From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Tue, 08 Jul 2025 06:57:07 +0000
Message-ID: <413255.rc2191645731@nixpkgs.nixlore.dev>
In-Reply-To: <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2191645731
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -49,6 +120,38 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace-fail "FEX_CONFIG_OPT(ThunkGuestLibs, THUNKGUESTLIBS);" "auto ThunkGuestLibs = []() { return \"$out/share/fex-emu/GuestThunks/\"; };" \
> +      --replace-fail "FEX_CONFIG_OPT(ThunkGuestLibs32, THUNKGUESTLIBS32);" "auto ThunkGuestLibs32 = []() { return \"$out/share/fex-emu/GuestThunks_32/\"; };"
> +    substituteInPlace Source/Tools/LinuxEmulation/LinuxSyscalls/FileManagement.h \
> +      --replace-fail "FEX_CONFIG_OPT(ThunkGuestLibs, THUNKGUESTLIBS);" "fextl::string ThunkGuestLibs() { return \"$out/share/fex-emu/GuestThunks/\"; }" \
> +      --replace-fail "FEX_CONFIG_OPT(ThunkGuestLibs32, THUNKGUESTLIBS32);" "fextl::string ThunkGuestLibs32() { return \"$out/share/fex-emu/GuestThunks_32/\"; }"
> +    substituteInPlace Source/Tools/LinuxEmulation/Thunks.cpp \
> +      --replace-fail "FEX_CONFIG_OPT(ThunkHostLibsPath, THUNKHOSTLIBS);" "fextl::string ThunkHostLibsPath() { return \"$out/lib/fex-emu/HostThunks/\"; }" \
> +      --replace-fail "FEX_CONFIG_OPT(ThunkHostLibsPath32, THUNKHOSTLIBS32);" "fextl::string ThunkHostLibsPath32() { return \"$out/lib/fex-emu/HostThunks/\"; }"

uh oh! should be `../HostThunks_32/` here!!

```
[ERROR] Tried to call guest function with arguments packed to a 64-bit address
Illegal instruction
```
