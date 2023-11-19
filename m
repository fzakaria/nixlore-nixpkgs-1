From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Sun, 19 Nov 2023 19:15:14 +0000
Message-ID: <268299.rc1398478512@nixpkgs.nixlore.dev>
In-Reply-To: <268299.rc1398267330@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.rc1398267330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1398478512
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keymapp/default.nix b/pkgs/applications/misc/keymapp/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-${version}.tar.gz";
> +    hash = "sha256-e9Ty3gMb+nkXGK8sND4ljyrIxP+1fLasiV6DoTiWmsU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook

so i tested it at home with my moonlander connected, the keymapp crashes as soon as one clicks on select file with 
```
[nix-shell:~/.cache/nixpkgs-review/pr-268299]$ keymapp
Overriding existing handler for signal 10. Set JSC_SIGNAL_FOR_GC if you want WebKit to use a different signal
Could not determine the accessibility bus address

(keymapp_bin:16664): GLib-GIO-ERROR **: 20:11:39.355: No GSettings schemas are installed on the system
SIGTRAP: trace trap
PC=0x7fe558180b87 m=0 sigcode=128
signal arrived during cgo execution

goroutine 1 [syscall, locked to thread]:
runtime.cgocall(0x822130, 0xc0001edb88)
        /usr/local/go/src/runtime/cgocall.go:157 +0x4b fp=0xc0001edb60 sp=0xc0001edb28 pc=0x41a96b
github.com/wailsapp/wails/v2/internal/frontend/desktop/linux._Cfunc_Opendialog(0xc0007d0900)
        _cgo_gotypes.go:643 +0x3f fp=0xc0001edb88 sp=0xc0001edb60 pc=0x80309f
github.com/wailsapp/wails/v2/internal/frontend/desktop/linux.(*Window).OpenFileDialog.func4.1(0x1?)
        /go/pkg/mod/github.com/wailsapp/wails/v2@v2.6.0/internal/frontend/desktop/linux/window.go:405 +0x3e fp=0xc0001edbc0 sp=0xc0001edb88 pc=0x8104be
github.com/wailsapp/wails/v2/internal/frontend/desktop/linux.(*Window).OpenFileDialog.func4()
        /go/pkg/mod/github.com/wailsapp/wails/v2@v2.6.0/internal/frontend/desktop/linux/window.go:405 +0x17 fp=0xc0001edbd8 sp=0xc0001edbc0 pc=0x810457

```
The log prior the stack shows that its complaining about the GSettings schema missing. other apps are also known to crash by that error.
On the package in my personal nix config, that went away by adding gapps hook, possibly here some extra work is needed, when having the wrapper script inbetween, so we should prevent double wrapping here.
