From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Wed, 06 Mar 2024 18:16:33 +0000
Message-ID: <284551.c1981512320@nixpkgs.nixlore.dev>
In-Reply-To: <284551@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#issuecomment-1981512320
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is dislike about this solution, is that there is no apparent indicator that a specific value is a sum-type. it just looks like a normal attribute set and you either have to discover it through configuring it wrong or reading the options source code? with the taggedSubmodule type that is IMHO clearer, but this code is clearer.

That's fair. Maybe it could be this instead:

```nix
{
  type = "foo";
  foo = {
    # ...
  };
}
```

This would be a combination of `attrTag` and `taggedSubmodule`.
