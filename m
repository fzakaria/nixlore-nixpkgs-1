From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusuma: 3.7.0 -> 3.9.0
Date: Thu, 13 Nov 2025 22:31:34 +0000
Message-ID: <411169.r3461957756@nixpkgs.nixlore.dev>
In-Reply-To: <411169@nixpkgs.nixlore.dev>
References: <411169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411169#pullrequestreview-3461957756
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems fine! Does bundlerApp not accept a function as an argument?  IE, instead of this:

```nix
bundlerApp rec {
  foo = "bar";
  baz = foo;
}
```
...could you do this?
```nix
bundlerApp (finalAttrs: {
  foo = "bar";
  baz = foo;
})
```

I only ask because I think that's preferred when its possible these days.

Reviewed-by: nicknovitski <nicknovitski@users.noreply.github.com>
