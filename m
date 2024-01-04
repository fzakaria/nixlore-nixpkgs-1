From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: Offer compressed image download
Date: Thu, 04 Jan 2024 15:19:15 +0000
Message-ID: <278715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278715
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**The problem**

When downloading a NixOS image, its contents are delivered uncompressed, which is is costly most of all in terms of **user time** waiting for the download, but also has a CDN cost, albeit not as high as the binary cache cost.

https://nixos.org/download offers `.iso` downloads.
It does not also provide `.iso.gz` or `.iso.zstd` or anything like that.
The download does not use HTTP-level compression either.

**Goal 1: HTTP compression**

Make the `.iso` downloads happen with [HTTP compression](https://developer.mozilla.org/en-US/docs/Web/HTTP/Compression) for clients that support it. All browsers do. All mature other clients do.

**Goal 2: `.iso.gz` file**

Not nearly as important as 1, but probably easy to deliver, as a side effect of implementing 1.

**Implementation**

Most web servers can be configured to transparently serve `foo.ext.gz` files as `foo.ext` with HTTP compression. Surely our CDN can do the same.
It may also be possible to automatically decompress server-side if the "real" `foo.ext` is missing. This way we don't have to send uncompressed files to the CDN. A lack of client-side decompression support is rare, although unfortunately `curl` by default does not advertise this capability.

Compression may or may not be a pure process. I'd suggest to make it part of the image deployment process, and not part of the Nix-based image build.


**Metadata**

* homepage URL:
* source URL:
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, ...

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278715
