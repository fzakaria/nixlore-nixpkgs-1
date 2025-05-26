From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Mon, 26 May 2025 18:50:42 +0000
Message-ID: <401565.c2910450637@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2910450637
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I like your thinking @2xsaiko. I'm having a little trouble following your proposal though, as I think you're using "type" in 2 different ways (or I'm misunderstanding you). Does this rewrite of your above example still capture the intent?

```
mkMerge [
  {
    untitled = [{foo = 1;}];
    special = {
      section.type = "untitled";
      bar = 2;
    };
  }
  {
    special.baz = 3;
  }
]
```

becomes

```
untitled {
  bar = 2
  baz = 3
}
untitled {
  foo = 1
}
```

In other words: there is a "magic" attribute here called "type" which has important semantics. To give a hint that it has special semantics, I think we should prefix it with one or two underscore. If we're targeting libconfuse specifically, I think we should call it `_name` or `__name` because that's the word for these "section types".

> Giving them an explicit order could also be handled via the override:
> [...]
> I think this is a good balance between the model being 100% accurate [...], and keeping both the implementation and the interface simple

I think I like this proposal. Curious to hear @MattSturgeon's thoughts.
