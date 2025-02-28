From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: init splitStringBy
Date: Fri, 28 Feb 2025 07:04:51 +0000
Message-ID: <385643.c2689893814@nixpkgs.nixlore.dev>
In-Reply-To: <385643@nixpkgs.nixlore.dev>
References: <385643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385643#issuecomment-2689893814
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like that, yeah, you got the point. Here are some more examples:

```nix
{
  # example1
  onLowerToUpper = (c1: c2: (builtins.match "[a-z]" c1 != null) && (builtins.match "[A-Z]" c2 != null));
  example = splitStringBy onLowerToUpper "fooBarBaz";

  # example2
  onSeparators = separators: c1: c2: builtins.elem c2 separators;
  example = splitStringBy (onSeparators [ "." "-" ]) "foo.bar-baz";
}
```
