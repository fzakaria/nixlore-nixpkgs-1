From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Mon, 27 Nov 2023 07:44:30 +0000
Message-ID: <269551.c1827283060@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1827283060
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the detection issue: Yeah, I don't think there's anything we can do about that. If they're specifically doing something to detect and handle NixOS, though, I think it's not *too* bad for them to have to change their detection code.

The disabling thing is fundamental to doing this with `tmpfiles.d` since it simply doesn't clean up after itself, and must affect `nix-ld` as currently implemented, too. If we want to not litter when the option is changed, we may have to resort to a custom activation script like is used for `/bin/sh`, except more complicated because it has to handle the disabled case, too.

Given that, maybe having a generic low level option to specify the FHS `ld.so` implementation is best. Then this module and the `nix-ld` module can both set it. If we do keep track of the state, I'd actually prefer to do it in `/lib`/`/lib64` alongside the file, so that the state dies together with the file in ephemeral root setups and the like.

Do we really want to support a manually-installed ELF loader on NixOS to any significant degree? I think supplying an option so a user can put any file they want there through configuration should be enough, and would simplify the activation script implementation. We certainly don't respect it if someone puts their own file in place of `/bin/sh`, and you can't even turn that behavior off. No one seems to mind.
