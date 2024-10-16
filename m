From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: don't include /var
Date: Wed, 16 Oct 2024 14:28:53 +0000
Message-ID: <348973.c2417011610@nixpkgs.nixlore.dev>
In-Reply-To: <348973@nixpkgs.nixlore.dev>
References: <348973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348973#issuecomment-2417011610
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a look at the packages that do populate `/var` with anything other than empty dirs using

    nix-locate --top-level -r '^/var/.*$' -t r -t r -t s

It's mostly stuff that does not belong in `/var`. I'd be fine with excluding `/var` by default; any package that populates it is broken IMHO.

> We could just force bind /var on activation at that point

I don't think that'd work reliably because I think if there's only one package with `var/` buildEnv makes it a symlink which we can't bind-mount over, making bubblewrap error out :/

The only way to do this reliably would be to remove `var/` from the env in a post-processing step or see whether buildEnv is able to to blocklisting for paths.
