From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: Iso images (because of squashfs)
Date: Sun, 23 Mar 2025 11:26:50 +0000
Message-ID: <390696.c2746158616@nixpkgs.nixlore.dev>
In-Reply-To: <390696@nixpkgs.nixlore.dev>
References: <390696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390696#issuecomment-2746158616
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we look at other derivations, for exemple `/nix/store/9m68vvhnsq5cpkskphgw84ikl9m6wjwp-coreutils-9.5` then the extra second is present on all OSes! Could it be an issue with the `aws-c-common` package ?

@FaustXVI, I don’t think this issue has anything to do with either `squashfs` or `aws-c-common` in particular; it’s a result of files in the Nix store having different timestamps on different systems. I don’t think it’s a problem with the `aws-c-common` package, because most people would get it from a binary cache, and [NAR files don’t include timestamps](https://nix.dev/manual/nix/2.26/store/file-system-object/content-address#serial-nix-archive); the timestamps are reset by Nix after it realizes the store path. I’m not sure where the difference comes from, but I would start looking at the file systems, or Nix itself, and interaction between them.

> On the xubuntu vm, it's on a `overlay`.

That means there are (multiple) different file systems below; what is it an overlay of?
