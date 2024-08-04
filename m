From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install gnomeExtensions package attribute is missing
Date: Sun, 04 Aug 2024 09:18:10 +0000
Message-ID: <332110.c2267454469@nixpkgs.nixlore.dev>
In-Reply-To: <332110@nixpkgs.nixlore.dev>
References: <332110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332110#issuecomment-2267454469
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  gnomeExtensions.focus-changer = /* … */;
}
```

is just a syntactic sugar for

```nix
{
  gnomeExtensions = {
    focus-changer = /* … */;
  };
}
```

and overlays perform only non-recursive attribute merge (using [`//` operator](https://nix.dev/manual/nix/2.23/language/operators#update)).
