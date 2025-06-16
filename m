From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `meta.position` specification is not overridable via `<pkg>.overrideAttrs` overriding
Date: Mon, 16 Jun 2025 11:01:35 +0000
Message-ID: <295907.c2976105438@nixpkgs.nixlore.dev>
In-Reply-To: <295907@nixpkgs.nixlore.dev>
References: <295907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295907#issuecomment-2976105438
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can override the position with `pos`:

```
(pkgs.hello.overrideAttrs { pos = builtins.unsafeGetAttrPos "description" pkgs.cowsay.meta; }).meta.position
```

But it's a bit annoying, because you'd have to replicate the logic in `mkDerivation` to get to the actual `meta.position` of `cowsay`.
