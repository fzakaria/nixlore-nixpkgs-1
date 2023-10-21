From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `qemu-utils`: reduce build closure size
Date: Sat, 21 Oct 2023 19:44:17 +0000
Message-ID: <262579.c1773905622@nixpkgs.nixlore.dev>
In-Reply-To: <262579@nixpkgs.nixlore.dev>
References: <262579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262579#issuecomment-1773905622
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a better way. An empty list of architectures can be specified, in which case it produces mostly just the tools, in about 80 seconds.

Without extraction (ie just overrides; internal package without attribute (for now?))
```console
$ ls result/
bin/     include/ libexec/ share/

$ ls result/bin/
elf2dmp  qemu-edid  qemu-img  qemu-io  qemu-kvm  qemu-nbd  qemu-pr-helper  qemu-storage-daemon

$ nix-store -q --references result/
/nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8
/nix/store/ig0kkzw4n2pws12dj7szjm71f1a43if6-zlib-1.3
/nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4
/nix/store/3b3mzw23bi8ga9jg8lh2pp0j61qnib77-liburing-2.4
/nix/store/5p7jmbpmq7clb3whbi6kyp50gmg54l2d-zstd-1.5.5
/nix/store/axyr8b6dmv24vxric98248hrb3nqnf7l-libaio-0.3.113
/nix/store/bhmynyjwzc2r6iqf7fhc3yzjcv3paiwa-curl-8.3.0
/nix/store/vawph0vsv3zwvknk6rhml51lx33lcspd-libcap-ng-0.8.3
/nix/store/646d9mid09n8h2zl8196l7912hziw92n-qemu-8.1.2

$ nix-store -q --size result
41949776
```
With extraction (ie `qemu-utils` proper)
```console
$ ls result/
bin  share

$ ls result/bin/
qemu-img  qemu-io  qemu-nbd

$ nix-store -q --size result
7361824

$ nix-store -q --references result/
/nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8
/nix/store/ig0kkzw4n2pws12dj7szjm71f1a43if6-zlib-1.3
/nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4
/nix/store/3b3mzw23bi8ga9jg8lh2pp0j61qnib77-liburing-2.4
/nix/store/5p7jmbpmq7clb3whbi6kyp50gmg54l2d-zstd-1.5.5
/nix/store/axyr8b6dmv24vxric98248hrb3nqnf7l-libaio-0.3.113
/nix/store/bhmynyjwzc2r6iqf7fhc3yzjcv3paiwa-curl-8.3.0
```
