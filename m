From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: Iso images (because of squashfs)
Date: Thu, 20 Mar 2025 13:34:43 +0000
Message-ID: <390696.c2740479321@nixpkgs.nixlore.dev>
In-Reply-To: <390696@nixpkgs.nixlore.dev>
References: <390696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390696#issuecomment-2740479321
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also any file timestamps which are after SOURCE_DATE_EPOCH will be clamped to SOURCE_DATE_EPOCH. So it is similar but not directly equivalent to the -all-time option.
>
> In this case setting SOURCE_DATE_EPOCH to 0, will be directly equivalent to the options -mkfs-time 0 -all-time 0.
>
> So the error message above means you have SOURCE_DATE_EPOCH set, but, it is not set to 0, otherwise all timestamps will be set to 0.

Yes indeed, it seems to be set to `315532800` and the explanation seems to be here : https://github.com/NixOS/nixpkgs/blob/7233f933c9d90e4ecdf4d1b3bd690248dd779038/pkgs/stdenv/generic/setup.sh#L590 and the commit that made the change is https://github.com/NixOS/nixpkgs/commit/bc4927a5263aef5f418e81dc97c23bbf57f23d81

And if I run `nix develop -i --command bash -c 'SOURCE_DATE_EPOCH=0 nix run .#default'` I do find the same result on all OSes indeed. Note that doing the same while building an `iso` doesn't fix the issue. Probably because it is override at some point by nix.

I think `squashfs` can be removed from any suspicion from now on.

However, according to the explanations given by @Mic92 at https://github.com/NixOS/nixpkgs/commit/bc4927a5263aef5f418e81dc97c23bbf57f23d81, we cannot set it lower as it would break all python packages and according to the comment that was present at that time, we cannot set it to 0 either and 1 would still cause the issue.

@Mic92 do you know if all that still stands or did anything changed ?

Either way, the `SOURCE_DATE_EPOCH` would be an ugly fix of what seems to be a nix bug : the time difference in the `/nix/store`.

Is this still the right place or should I open a issue in the `nix` project ?
