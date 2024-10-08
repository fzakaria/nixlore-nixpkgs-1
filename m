From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not sign with package `qdigidoc` and eID card
Date: Tue, 08 Oct 2024 09:43:17 +0000
Message-ID: <334397.c2399369129@nixpkgs.nixlore.dev>
In-Reply-To: <334397@nixpkgs.nixlore.dev>
References: <334397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334397#issuecomment-2399369129
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're using `/nix/store/h3dn7hm1418sn02jbfnrbzm0dz673wad-qdigidoc-4.5.1`, as can be seen all the way in the right of the library path. I don't know which nixpkgs checkout this is coming from.

I confirmed I also cannot sign with this, but I am able to by using one built straight from nixpkgs:

```
git clone https://github.com/NixOS/nixpkgs/
cd nixpkgs
$(nix-build -A qdigidoc)/bin/qdigidoc
```

That's `/nix/store/nywycvjm6rrw3ghpm5gmvr5rrlfyr11k-qdigidoc-4.5.1` for me (you can also `nix-store -r` it). Please try executing qdigidoc from there (wiping `~/.digidocpp` before, and making sure no other qdigidoc is running).
