From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stripzip-rs: init at 0.0.2, canonicalize-jars-hook: use stripzip-rs, canonicalize-jar: remove
Date: Mon, 11 Mar 2024 16:09:09 +0000
Message-ID: <286805.c1988809914@nixpkgs.nixlore.dev>
In-Reply-To: <286805@nixpkgs.nixlore.dev>
References: <286805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286805#issuecomment-1988809914
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We could perhaps even move it into the nixpkgs tree, as that would help with transparency
> 
> Yes that would be much better than hiding it deep inside a setuphook. I can imagine this being useful in other places too. It almost seems worth adding to `mkDerivation`. It will auto-run `strip` on ELFs but it could also strip archives too.

Adding it to `mkDerivation` would probably just cause a circular reference, so that probably won't happen (and it would cause mass rebuilds, because it will be a dependency even if a package doesn't actually use it)

Also, it might be more of a hassle to use it in a setup-hook than call it manually (though I'm not against creating a setup-hook)

Also, I'm not sure if other zip archives also have this problem.
The main problem in jar files is the fact that the `MANIFEST.MF` file will always have a last modified date set to the current time (the `.class` files usually inherit the creation date of the original `.java` files)
However I haven't actually tested outputting archives other than jars in a derivation. I'll look into it.
