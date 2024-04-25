From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DRAFT: mesa: 24.0.5 -> 24.1.0-rc1
Date: Thu, 25 Apr 2024 12:34:20 +0000
Message-ID: <306738.c2077076715@nixpkgs.nixlore.dev>
In-Reply-To: <306738@nixpkgs.nixlore.dev>
References: <306738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306738#issuecomment-2077076715
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building an sd-card aarch64 image on an x86_64 host, with the `i915` module enabled:
```
error: builder for '/nix/store/hb2vr3wnh3390fws613cvbvy1jv7q2cx-linux-aarch64-unknown-linux-gnu-6.6.28-modules-shrunk.drv' failed with exit code 1;
       last 25 log lines:
<<<cut for brevity>>>
       > root module: i915
       > modprobe: FATAL: Module i915 not found in directory /nix/store/fvhlhq4rqm30pcfz7lj302f34x8h86b4-linux-aarch64-unknown-linux-gnu-6.6.28-modules/lib/modules/6.6.28
       For full logs, run 'nix log /nix/store/hb2vr3wnh3390fws613cvbvy1jv7q2cx-linux-aarch64-unknown-linux-gnu-6.6.28-modules-shrunk.drv'.
error: 1 dependencies of derivation '/nix/store/5z4j2pvk4gfm4h62i0hkb6rddvnjwwaw-initrd-linux-aarch64-unknown-linux-gnu-6.6.28.drv' failed to build
error: 1 dependencies of derivation '/nix/store/14zdz42wzycqnihnj99xspvys0hk7hb8-nixos-system-sd-card-24.05.20240425.37af7a6.drv' failed to build
```
