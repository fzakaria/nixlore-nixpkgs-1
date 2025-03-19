From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: Iso images (because of squashfs)
Date: Wed, 19 Mar 2025 09:46:10 +0000
Message-ID: <390696.c2735955983@nixpkgs.nixlore.dev>
In-Reply-To: <390696@nixpkgs.nixlore.dev>
References: <390696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390696#issuecomment-2735955983
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh ! Nice ! Well done @ruuda 

> Could you make a derivation that just runs ls --recursive --full-time on the aws-c-common store path?

Done, you can now run `nix run .#ls` to do that. And it shows a difference indeed !
So @plougher , it seems the input is different indeed.

I also added the possibility to add arguments to `squashfs` on the default command.

Good news, I found a way to have the same result on both Oses : 
```
nix develop -i --command bash -c "unset SOURCE_DATE_EPOCH && nix run .#default -- -all-time 0 -mkfs-time 0"
```

Interestingly, the `unset` is necessary because `squashfs` complains with : 
```
FATAL ERROR: SOURCE_DATE_EPOCH and command line options can't be used at the same time to set timestamp(s)
```

However, both options `-all-time` and `-mkfs-time` are necessary to have a reproducible result. @plougher, is `SOURCE_DATE_EPOCH` used for this options ?

> The next question is then of course, why the second difference? I would start by checking what file system /nix/store is, is it the same in both cases?

On my NixOS, `/nix/store` is on a `ext4`.
On the xubuntu vm, it's on a `overlay`.

However, I also added a NixOS vm which also runs on a `overlay` filesystem. In the NixOS vm, the result is the same as on my NixOS (it has the extra second).

If we look at other derivations, for exemple `/nix/store/9m68vvhnsq5cpkskphgw84ikl9m6wjwp-coreutils-9.5` then the extra second is present on all OSes !
Could it be an issue with the `aws-c-common` package ?
