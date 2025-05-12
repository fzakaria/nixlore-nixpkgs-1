From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 12 May 2025 13:41:19 +0000
Message-ID: <406306.c2872628711@nixpkgs.nixlore.dev>
In-Reply-To: <406306@nixpkgs.nixlore.dev>
References: <406306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406306#issuecomment-2872628711
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Upstream bug report](https://tracker.ceph.com/issues/71269) located.
And my not-very-C++ eyes would chalk it up to [upstream PR 44990](https://github.com/apache/arrow/pull/44990) which [changed a pointer to a factory](https://github.com/apache/arrow/pull/44990/files#diff-05802abb678d7f865de06497651d9ca057bf0b44ec37ceeae2a5d720ffe98e28R338-R339) AFAICT which would match the `std::shared_ptr<_>` vs. `std::function<std::unique_ptr<_>()>` signature.

(the [changelog for arrow 20](https://arrow.apache.org/release/20.0.0.html) does not list breaking changes)

The (ceph git submodule) [*s3select* already has an open PR for this](https://github.com/ceph/s3select/pull/169) it seems.
Since [we are already patching for arrow 18](https://github.com/NixOS/nixpkgs/blob/56ad754f5ba91a6f06fce0553fe3b2be7a178204/pkgs/tools/filesystems/ceph/default.nix#L371-L377) I think it should be possible to just slap the patch onto that with a bit of wiggle room.
I'll see what I can do on that end.
