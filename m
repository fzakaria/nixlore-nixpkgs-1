From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libserdes: link with libc++ libc++abi; fix darwin build
Date: Tue, 28 Nov 2023 14:00:22 +0000
Message-ID: <270605.rc1407810769@nixpkgs.nixlore.dev>
In-Reply-To: <270605.rc1407788251@nixpkgs.nixlore.dev>
References: <270605@nixpkgs.nixlore.dev> <270605.rc1407788251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270605#discussion_r1407810769
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libserdes/default.nix b/pkgs/development/libraries/libserdes/default.nix
> @@ -39,6 +39,9 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      patchShebangs configure lds-gen.pl
> +  '' + lib.optionalString (stdenv.cc.libcxx != null) ''
> +    substituteInPlace src-cpp/Makefile \
> +      --replace "LIBS += -lstdc++" "LIBS += -lc++ -l${stdenv.cc.libcxx.cxxabi.libName}"

NIX_LDFLAGS would add the c++ libraries to all targets, regardless of if they are c++ or not.

the build log is linked at the top of the  PR request: https://hydra.nixos.org/build/241150556 [raw logs](https://cache.nixos.org/log/sb4wbwqqbxcpca30vrd9838i24wgclq2-libserdes-6.2.0.drv)

so seems like this is #166205 from skimming the issue.
first few lines:
```
Undefined symbols for architecture x86_64:
  "std::length_error::~length_error()", referenced from:
      std::__1::__throw_length_error[abi:v160006](char const*) in Serdes.o
  "std::terminate()", referenced from:
      ___clang_call_terminate in Serdes.o
  "typeinfo for std::length_error", referenced from:
      std::__1::__throw_length_error[abi:v160006](char const*) in Serdes.o
  "typeinfo for std::runtime_error", referenced from:
      typeinfo for avro::Exception in Serdes.o
  "vtable for __cxxabiv1::__class_type_info", referenced from:
      typeinfo for Serdes::Handle in Serdes.o
      typeinfo for Serdes::Conf in Serdes.o
      typeinfo for Serdes::Schema in Serdes.o
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
  "vtable for __cxxabiv1::__si_class_type_info", referenced from:
      typeinfo for Serdes::HandleImpl in Serdes.o
      typeinfo for Serdes::ConfImpl in Serdes.o
      typeinfo for Serdes::SchemaImpl in Serdes.o
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
  "vtable for __cxxabiv1::__vmi_class_type_info", referenced from:
      typeinfo for avro::Exception in Serdes.o
      typeinfo for Serdes::Avro in Serdes.o
      typeinfo for Serdes::AvroImpl in Serdes.o
```
