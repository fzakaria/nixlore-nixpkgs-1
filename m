From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: set vm.overcommit_memory using mkDefault
Date: Wed, 11 Sep 2024 14:55:06 +0000
Message-ID: <340238.c2343913428@nixpkgs.nixlore.dev>
In-Reply-To: <340238@nixpkgs.nixlore.dev>
References: <340238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340238#issuecomment-2343913428
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this need to be a custom type instead of `oneOf [ bool str int (enum [ null ]) ]`?

Ideally just use that type, but otherwise try with `mergeEqualOption`.

-----

Also, it looks like the conversion to string should be done in the type so that equivalent definitions are accepted despite the convenient "syntax", e.g. `lib.mkMerge [ 1 "1" ]` should probably be valid as either one results in `"${n}=1"` in the generated file.

-----

Note that as a workaround you can set it once with `mkForce "1"` in your own configuration.
