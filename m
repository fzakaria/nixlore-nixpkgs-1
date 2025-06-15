From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e2fsprogs: support mkfs.ext4 -d with libarchive
Date: Sun, 15 Jun 2025 11:35:50 +0000
Message-ID: <408333.c2973688380@nixpkgs.nixlore.dev>
In-Reply-To: <408333@nixpkgs.nixlore.dev>
References: <408333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408333#issuecomment-2973688380
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @tytso! Thanks for the swift reply on this and on the other PR! In NixOS/Nixpkgs, we usually pin and follow dependencies quite intimately; our convention is that we will rebuild a package if even one of its dependencies changes. Following this I decided to simply use `--with-libarchive=direct` because here we expect `e2fsprogs` to be rebuilt when `libarchive` changes. So not a problem here, this PR implements the intended behaviour already :D

And thank you really, for the explanation and consideration on other distributions - I originally didn't understand the use of `dlopen` 😅 so I made really minimal changes upstream to not break things I don't understand.

My hands are quite full at the moment but I still want to experiment with the `dlopen` approach on darwin. If I manage to come up with something I will reply to you on the upstream PR and open a new PR to address this. In the meantime though I think `--with-libarchive=direct` is sensible if `dlopen` can't work. :)
