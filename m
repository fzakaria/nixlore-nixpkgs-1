From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `rerun` binary from `rerun-sdk` fail to start the standalone viewer and the web viewer
Date: Wed, 12 Jun 2024 16:35:29 +0000
Message-ID: <319165.c2163472041@nixpkgs.nixlore.dev>
In-Reply-To: <319165@nixpkgs.nixlore.dev>
References: <319165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319165#issuecomment-2163472041
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To begin with, I think we should split `python3Packages.rerun-sdk`'s outputs, at the least, into `[ "out" "bin" ]`. Then you could use the full-featured binary from the top-level along with the python module

RE: web viewer

H'm, I think we're letting `maturin` select default features.

RE: standalone viewer

Seems to work for me:
```
❯ nix flake metadata nixpkgs
...
Path:          /nix/store/z71lmgd0ydfnax1b13zbrls5idf1y7ak-source
Revision:      bfb7a882678e518398ce9a31a881538679f6f092
Last modified: 2024-05-24 00:06:08
❯ nix shell nixpkgs#python3Packages.rerun-sdk
❯ rerun
[2024-06-12T16:30:56Z INFO  egui_wgpu] There were 2 available wgpu adapters: {backend: Vulkan, device_type: IntegratedGpu, name: "Intel(R) Xe Graphics (TGL GT2)", driver: "Intel open-source Mesa driver", driver_info: "Mesa 24.0.7", vendor: 0x8086, device: 0x9A49}, {backend: Vulkan, device_type: Cpu, name: "llvmpipe (LLVM 17.0.6, 256 bits)", driver: "llvmpipe", driver_info: "Mesa 24.0.7 (LLVM 17.0.6)", vendor: 0x10005}
[2024-06-12T16:30:56Z INFO  tracing::span] perform;
[2024-06-12T16:30:56Z INFO  zbus::handshake] write_command; command=Auth(Some(External), Some([49, 48, 48, 48]))
[2024-06-12T16:30:56Z INFO  tracing::span] read_command;
[2024-06-12T16:30:56Z INFO  zbus::handshake] write_command; command=NegotiateUnixFD
[2024-06-12T16:30:56Z INFO  tracing::span] read_command;
[2024-06-12T16:30:56Z INFO  zbus::handshake] write_command; command=Begin
[2024-06-12T16:30:56Z INFO  tracing::span] socket reader;
[2024-06-12T16:30:56Z INFO  tracing::span] perform;
[2024-06-12T16:30:56Z INFO  zbus::handshake] write_command; command=Auth(Some(External), Some([49, 48, 48, 48]))
[2024-06-12T16:30:56Z INFO  tracing::span] read_command;
[2024-06-12T16:30:56Z INFO  zbus::handshake] write_command; command=NegotiateUnixFD
[2024-06-12T16:30:56Z INFO  tracing::span] read_command;
[2024-06-12T16:30:56Z INFO  zbus::handshake] write_command; command=Begin
[2024-06-12T16:30:56Z INFO  tracing::span] socket reader;
[2024-06-12T16:30:56Z INFO  zbus::connection] {}; obj_server_task_name="ObjectServer task"
[2024-06-12T16:30:56Z INFO  zbus::object_server] dispatch_message; msg=Msg { type: MethodCall, sender: UniqueName(Str(Borrowed(":1.1"))), path: ObjectPath("/org/a11y/atspi/accessible/root"), iface: InterfaceName(Str(Borrowed("org.freedesktop.DBus.Properties"))), member: MemberName(Str(Borrowed("Set"))), body: Signature("ssv") }
[2024-06-12T16:30:56Z INFO  zbus::object_server] dispatch_method_call; msg=Msg { type: MethodCall, sender: UniqueName(Str(Borrowed(":1.1"))), path: ObjectPath("/org/a11y/atspi/accessible/root"), iface: InterfaceName(Str(Borrowed("org.freedesktop.DBus.Properties"))), member: MemberName(Str(Borrowed("Set"))), body: Signature("ssv") }
[2024-06-12T16:30:56Z INFO  zbus::object_server] dispatch_method_call_try; msg=Msg { type: MethodCall, sender: UniqueName(Str(Borrowed(":1.1"))), path: ObjectPath("/org/a11y/atspi/accessible/root"), iface: InterfaceName(Str(Borrowed("org.freedesktop.DBus.Properties"))), member: MemberName(Str(Borrowed("Set"))), body: Signature("ssv") }
```
Same when I use `github:NixOS/nixpkgs-unstable` and for `github:NixOS/nixos-24.05`

Could something be wrong with your local X/Wayland set-up?
