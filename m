From: "hexclover" <hexclover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set pname, version and name correctly in buildFHSEnvBubblewrap
Date: Mon, 30 Oct 2023 04:08:47 +0000
Message-ID: <262506.c1784446437@nixpkgs.nixlore.dev>
In-Reply-To: <262506@nixpkgs.nixlore.dev>
References: <262506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506#issuecomment-1784446437
X-GitHub-Login: hexclover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `name` was more meant for things like Steam which don't really have a version. If you have pname + version, you should just use those directly.

I see, but Is this some sort of common sense / common practice in the Nix world, or has this been stated clearly in the documentation for `buildFHSEnvBubblewrap`? I have assumed that even if one choose to use `pname` they can still legally omit `version` (so `name` is not special in this aspect), since there is no assertion against that. 

> I think the a better fix for this issue would be to adjust wrapType2 to take version + pname without name and stop passing custom combined names everywhere.

It is indeed easy to fix an inappropriate use of the function, but since this is a library, in order to prevent future misuse, maybe we should either

1. document clearly which kind of argument combinations we accept, and maybe raise an error if the arguments are invalid.
2. ensure the API is "robust" enough in various situations, e. g. the `name` argument can contain a version string or not.
