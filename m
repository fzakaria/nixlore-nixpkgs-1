From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_rssh support
Date: Wed, 11 Sep 2024 21:40:21 +0000
Message-ID: <336609.c2344751440@nixpkgs.nixlore.dev>
In-Reply-To: <336609@nixpkgs.nixlore.dev>
References: <336609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336609#issuecomment-2344751440
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there anything I should improve, so that this can be merged?
> 
> Something that could be improved is adopting [RFC0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) freeform options. For example, see #276106 for how `security.pam.u2f` was converted. It's not a blocker for merging since we can always rename the options later, but it will reduce confusion for users if the options start out with the right names. (For example, instead of `security.pam.rssh.authorizedKeysFile`, we would have `security.pam.rssh.settings.auth_key_file`.)

I adapted the module accordingly and removed the `loglevel` and `authorizedKeysCommand` options, assuming that they are of little interest for most users and therefore do not require documentation in the NixOS manual beyond the general reference to the upstream documentation. I can of course re‐add them to `settings`, if that assumption is incorrect.

Thank you for catching the typos.
