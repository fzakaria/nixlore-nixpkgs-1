From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.openusd: 25.02a -> 25.05; opensubdiv: fix static target path
Date: Sun, 18 May 2025 14:28:27 +0000
Message-ID: <408041.c2889021991@nixpkgs.nixlore.dev>
In-Reply-To: <408041@nixpkgs.nixlore.dev>
References: <408041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408041#issuecomment-2889021991
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me on linux. I don't think it's an oom. Maybe it needs openimageio v2 after all? Or some other change
```
/nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: libusd_ms.so: undefined reference to `OSL_v1_13::OSLQuery::open_bytecode(OpenImageIO_v3_0::basic_string_view<char, std::char_traits<char> >)'
/nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: libusd_ms.so: undefined reference to `OpenImageIO_v3_0::ustring::empty_std_string[abi:cxx11]'
/nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: libusd_ms.so: undefined reference to `OpenImageIO_v3_0::TypeDesc::c_str() const'
/nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: libusd_ms.so: undefined reference to `OSL_v1_13::OSLQuery::open(OpenImageIO_v3_0::basic_string_view<char, std::char_traits<char> >, OpenImageIO_v3_0::basic_string_view<char, std::char_traits<char> >)'
collect2: error: ld returned 1 exit status
ninja: build stopped: subcommand failed.
```
[openusd-x86_64-linux.log](https://github.com/user-attachments/files/20273250/openusd-x86_64-linux.log)

Also, I haven't worked with c++ in a while, so could you give some context for the `opensubdiv` change? Maybe it's completely obvious to others, and this is not a blocker, but it's not fully clear to me what it does and why we need it

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408041`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- openusd
- python312Packages.openusd
- python313Packages.openusd

  :white_check_mark: 6 packages built:

- blender
- blender-hip
- blendfarm
- opensubdiv
- opensubdiv.dev
- opensubdiv.static
