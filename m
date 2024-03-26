From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Tue, 26 Mar 2024 22:54:35 +0000
Message-ID: <287846.c2021603368@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-2021603368
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the issue is one huge `.a` file, which can actually be compressed quite nicely.
```
zstd ck6/lib/libdevice_operations.a -o libdevice_operations.a
ck6/lib/libdevice_operations.a :  4.94%   (  3.69 GiB =>    186 MiB, libdevice_operations.a) 
```
And `migraphx` and `miopen`, the only downstrem dependencies that I found, do not retain a runtime dependency on `libdevice_operations.a` and are also nowhere near that offensively large.

So I am actually tempted to compress that file in the output of the original build derivation, and then have another derivation based on `runCommandLocal` to decompress it.

Is that the kind of evil sorcery that would be allowed in nixpkgs?
