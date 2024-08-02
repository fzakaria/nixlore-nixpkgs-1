From: "multivac61" <multivac61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: age-plugin-fido2-hmac (aarch64-darwin)
Date: Fri, 02 Aug 2024 12:48:42 +0000
Message-ID: <331765.c2265318998@nixpkgs.nixlore.dev>
In-Reply-To: <331765@nixpkgs.nixlore.dev>
References: <331765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331765#issuecomment-2265318998
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had taken a stab at it myself, the biggest obstacle being the use of `/opt/homebrew/...` in [fido2_static_arm64.go](https://github.com/keys-pub/go-libfido2/blob/v1.5.3/fido2_static_arm64.go)

here is the code

```nix
{ lib
, stdenv
, buildGoModule
, fetchFromGitHub
, libfido2
, hidapi
, openssl
, libcbor
, darwin
, pkgs
, makeWrapper
, ...
}:

let
  static-openssl = openssl.override { static = true; };
  static-libcbor = libcbor.override { static = true; };
in
buildGoModule rec {
  pname = "age-plugin-fido2-hmac";
  version = "0.2.3";

  src = fetchFromGitHub {
    owner = "olastor";
    repo = "age-plugin-fido2-hmac";
    rev = "v${version}";
    hash = "sha256-P2gNOZeuODWEb/puFe6EA1wW3pc0xgM567qe4FKbFXg=";
  };

  vendorHash = "sha256-h4/tyq9oZt41IfRJmmsLHUpJiPJ7YuFu59ccM7jHsFo=";

  tags = [ "libfido2" "webassets_embed" ];

  ldflags = [ "-s" "-w" ];

  # CGO_ENABLED = 0;

  # Clipboard support on X11 and Wayland
  nativeBuildInputs = [ makeWrapper ];
  # buildPhase = '' go build ./cmd/... '';

  postConfigure =
    (
      lib.optionalString stdenv.isDarwin ''
        substituteInPlace \
          vendor/github.com/keys-pub/go-libfido2/fido2_static_arm64.go \
          --replace-fail "/opt/homebrew/opt/libfido2/lib/libfido2.a" "${lib.getLib libfido2}/lib/libfido2.a" \
          --replace-fail "/opt/homebrew/opt/openssl@3/lib/libcrypto.a" "${lib.getLib static-openssl}/lib/libcrypto.a" \
          --replace-fail "/darwin/arm64/lib/libcbor.a" "${lib.getLib static-libcbor}/lib/libcbor.a" \
          --replace-fail "/opt/homebrew/opt/libfido2/include" "${lib.getLib libfido2.dev}/include" \
          --replace-fail "/opt/homebrew/opt/openssl@3/include" "${lib.getLib static-openssl.dev}/include -I${lib.getLib hidapi}/include" \
          --replace-fail "SRCDIR" "" \
          --replace-fail "''$" "" \
          --replace-fail "{}" ""

        cat vendor/github.com/keys-pub/go-libfido2/fido2_static_arm64.go
      ''
    );

  makeFlags = [
    "INSTALL=install"
    "PREFIX=$(out)"
    "VERBOSE=1"
  ];

  buildInputs = [ libfido2 hidapi ];
  extraBuildInputs = [ libfido2 hidapi ];
  propagatedBuildInputs = [
    libfido2
    hidapi
    static-libcbor
    static-openssl
  ] ++ lib.optional stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
    IOKit
    CoreFoundation
    darwin.cctools
    pkgs.darwin.apple_sdk.frameworks.SystemConfiguration
    darwin.apple_sdk.frameworks.CoreServices
    darwin.developer_cmds
    darwin.DarwinTools
  ]);

  meta = with lib; {
    description = "Age plugin to encrypt files with fido2 tokens using the hmac-secret extension and non-discoverable credentials";
    homepage = "https://github.com/olastor/age-plugin-fido2-hmac/";
    license = licenses.mit;
    maintainers = with maintainers; [ matthewcroughan ];
    mainProgram = "age-plugin-fido2-hmac";
  };
}
```

Running `nix build .#age-plugin-fido2-hmac` [on my branch](https://github.com/multivac61/nixpkgs/tree/age-plugin-fido2-hmac-darwin-aarch64) yields the following...


```
❯ nix build .#age-plugin-fido2-hmac | pbcopy
error: builder for '/nix/store/byrkqy858a3g5833dnjr2mcpi1hqqgbz-age-plugin-fido2-hmac-0.2.3.drv' failed with exit code 1;
       last 25 log lines:
       > #cgo darwin LDFLAGS: -framework CoreFoundation -framework IOKit /nix/store/1yvldyfphzbawrai7ag0lyw651px0jnf-libfido2-1.14.0/lib/libfido2.a /nix/store/jlsgk7ldw4lsffq1pwa3y9d03wal47wj-openssl-3.0.13/lib/libcrypto.a /nix/store/f05dlvbxc2qqlsk4yz8z2ifq7jkd34fi-libcbor-0.11.0/lib/libcbor.a
       > #cgo darwin CFLAGS: -I/nix/store/1w62akgarqvvsriim88f40jkf4ji8s8s-libfido2-1.14.0-dev/include -I/nix/store/l6593vlr1dc5lagd55ggrcb2kwghjrys-openssl-3.0.13-dev/include -I/nix/store/xbhr9w825vpk8bdi3xz96snddd3k14ld-hidapi-0.14.0/include
       > */
       > import "C"
       > Running phase: buildPhase
       > Building subPackage ./cmd/age-plugin-fido2-hmac
       > # github.com/olastor/age-plugin-fido2-hmac/cmd/age-plugin-fido2-hmac
       > /nix/store/m4ip3yyqg4k2pilbyfczgiy8xqvh4554-go-1.22.3/share/go/pkg/tool/darwin_arm64/link: running clang failed: exit status 1
       > Undefined symbols for architecture arm64:
       >   "_hid_close", referenced from:
       >       _fido_hid_close in libfido2.a(hid_hidapi.c.o)
       >      (maybe you meant: _fido_hid_close)
       >   "_hid_enumerate", referenced from:
       >       _fido_hid_manifest in libfido2.a(hid_hidapi.c.o)
       >   "_hid_free_enumeration", referenced from:
       >       _fido_hid_manifest in libfido2.a(hid_hidapi.c.o)
       >   "_hid_open_path", referenced from:
       >       _fido_hid_open in libfido2.a(hid_hidapi.c.o)
       >   "_hid_read_timeout", referenced from:
       >       _fido_hid_read in libfido2.a(hid_hidapi.c.o)
       >   "_hid_write", referenced from:
       >       _fido_hid_write in libfido2.a(hid_hidapi.c.o)
       >      (maybe you meant: _fido_hid_write)
       > ld: symbol(s) not found for architecture arm64
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       For full logs, run 'nix log /nix/store/byrkqy858a3g5833dnjr2mcpi1hqqgbz-age-plugin-fido2-hmac-0.2.3.drv'.
```
