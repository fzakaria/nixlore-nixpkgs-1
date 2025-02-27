From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: init splitStringBy
Date: Thu, 27 Feb 2025 22:31:13 +0000
Message-ID: <385643.c2689252400@nixpkgs.nixlore.dev>
In-Reply-To: <385643@nixpkgs.nixlore.dev>
References: <385643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385643#issuecomment-2689252400
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thinking out loud here: how about, instead of passing specific parameters, pass only one lambda that takes 2 parameters (the current letter and the next one) and returns a boolean? This would open up to more use cases, don't you think?

Something like?

```nix
{
  splitOnLowerToUpper = splitStringBy (c1: c2: builtins.match "[a-z]" c1 != null && builtins.match "[A-Z]" c2 != null);
  
  # "fooBarBaz" -> [ "foo" "Bar" "Baz" ]
  example = splitOnLowerToUpper "fooBarBaz";
}
```

If so, it's indeed a better idea. Thank you for the suggestion!
