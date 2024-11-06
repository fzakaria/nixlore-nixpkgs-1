From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package/Module request: sops-nix
Date: Wed, 06 Nov 2024 05:42:55 +0000
Message-ID: <270710.c2458768751@nixpkgs.nixlore.dev>
In-Reply-To: <270710@nixpkgs.nixlore.dev>
References: <270710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270710#issuecomment-2458768751
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding it to nixpkgs would make setup easier, by not having to do things like this:

```nix
{
  imports = [
    "${
      builtins.fetchTarball {
        url = "https://github.com/Mic92/sops-nix/archive/59d6988329626132eaf107761643f55eb979eef1.tar.gz";
        sha256 = "0s33avmzay60bzx29fwpqpx5k30wgqqvll6h1mjc6kqvf3xqhsb4";
      }
    }/modules/sops"
  ];
}
```

Nixpkgs has releases, so it should be easier to manage for anyone not comfortable with just trying current HEAD.

[Nixpkgs options are easily searchable](https://search.nixos.org/options).

The [known limitations](https://github.com/Mic92/sops-nix/blob/aa5caa129bd96b7883fa5164dae7d91279ecb9d2/README.md#known-limitations) seem rather niche, and probably wouldn't be blockers for most users. It would still be useful to mention them.

But most importantly, AFAIK there's currently no simple way to manage secrets while using vanilla nixpkgs. sops-nix seems like an excellent first choice for this.
