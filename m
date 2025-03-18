From: "Remedan" <Remedan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezor-suite: fails to build
Date: Tue, 18 Mar 2025 09:24:07 +0000
Message-ID: <374187.c2732268207@nixpkgs.nixlore.dev>
In-Reply-To: <374187@nixpkgs.nixlore.dev>
References: <374187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374187#issuecomment-2732268207
X-GitHub-Login: Remedan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package still fails to build for me with the following message:

```
❯ NIXPKGS_ALLOW_UNFREE=1 nix shell --impure nixpkgs#trezor-suite
error: builder for '/nix/store/ky1xvkh859jwhpr0dm54bk2xxvv9fncx-trezord-go-2.0.33.drv' failed with exit code 1;
       last 22 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/wxayj37h4cfsr615cyxigsf1b2gwg7cw-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/im3ysryf399blv41s4jjdqc91yg9j57p-616473d53a8ae49f1099e36ab05a2981a08fa606.patch
       > patching file usb/lowlevel/libusb/libusb.go
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage .
       > # github.com/trezor/trezord-go/usb/lowlevel/libusb
       > usb/lowlevel/libusb/libusb.go:408:10: cannot define new methods on non-local type Struct_Libusb_Endpoint_Descriptor
       > usb/lowlevel/libusb/libusb.go:461:10: cannot define new methods on non-local type Struct_Libusb_Interface_Descriptor
       > usb/lowlevel/libusb/libusb.go:519:10: cannot define new methods on non-local type Struct_Libusb_Interface
       > usb/lowlevel/libusb/libusb.go:569:10: cannot define new methods on non-local type Struct_Libusb_Config_Descriptor
       > usb/lowlevel/libusb/libusb.go:630:10: cannot define new methods on non-local type Struct_Libusb_SS_Endpoint_Companion_Descriptor
       > usb/lowlevel/libusb/libusb.go:657:10: cannot define new methods on non-local type Struct_Libusb_BOS_Dev_Capability_Descriptor
       > usb/lowlevel/libusb/libusb.go:683:10: cannot define new methods on non-local type Struct_Libusb_BOS_Descriptor
       > usb/lowlevel/libusb/libusb.go:718:10: cannot define new methods on non-local type Struct_Libusb_USB_2_0_Extension_Descriptor
       > usb/lowlevel/libusb/libusb.go:748:10: cannot define new methods on non-local type Struct_Libusb_SS_USB_Device_Capability_Descriptor
       > usb/lowlevel/libusb/libusb.go:779:10: cannot define new methods on non-local type Struct_Libusb_Container_ID_Descriptor
       > usb/lowlevel/libusb/libusb.go:779:10: too many errors
       For full logs, run 'nix-store -l /nix/store/ky1xvkh859jwhpr0dm54bk2xxvv9fncx-trezord-go-2.0.33.drv'.
error: 1 dependencies of derivation '/nix/store/wp6n1vwdqkksa211va9qdh9h1i17v9kl-trezor-suite-25.2.2.drv' failed to build
```
