From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib.systems.inspect:_isEfi_=E2=86=92_hasEfi_ren?= =?utf-8?q?ame?=
Date: Mon, 30 Oct 2023 04:53:13 +0000
Message-ID: <263711.r1703258888@nixpkgs.nixlore.dev>
In-Reply-To: <263711@nixpkgs.nixlore.dev>
References: <263711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263711#pullrequestreview-1703258888
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we just get rid of `isEfi` completely?

EFI (or UEFI) is a property of a specific *motherboard*, not a CPU or an architecture.

This is only used in two places: `systemd` and `gnu-efi`.  Frankly it should just be copied into their respective `meta.platforms` attributes and the `isEfi` attribute deprecated.

@RaitoBezarius it looks like your #231951 doesn't even use this?

I don't want to drag things out, but if we're going to deprecate `isEfi` let's not add another misfeature `hasEfi` that needs to be deprecated in the next cycle...

I'll submit an alternative that just moves this into `systemd` and `gnu-efi`.  If you all still want to go with this PR, please at least apply the change below.
