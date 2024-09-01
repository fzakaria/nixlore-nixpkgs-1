From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/foot: misc usability improvements of module
Date: Sun, 01 Sep 2024 10:47:18 +0000
Message-ID: <338636.c2323282378@nixpkgs.nixlore.dev>
In-Reply-To: <338636@nixpkgs.nixlore.dev>
References: <338636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338636#issuecomment-2323282378
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't make sense to me. I added a theme option only because there are bundled theme config files. If a user wants to add a theme from other place they can simply use `include` directly. And the path can point to any config file. This makes the theme option a alias of include which makes no sense to me.

You could say that the theme option is an alias for `includes = [ "${config.programs.foot.package.themes}/…" ]` the same way, but I agree that it makes sense as it is pretty convenient. By making it support paths as well I just want to prevent user frustration, e.g.:

- Them getting the impression *only* built in themes may be used.
- If they know that arbitrary themes may be used, it'd be confusing if they tried adding it via this option and it not working.

Overall it is very simple logic that can prevent user frustration, so I think it's work it. Thanks to merging logic in the module system, there is no problem with having more than one way to do things in principle (as having the theme option in the first place shows).
