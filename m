From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.terra on darwin
Date: Fri, 19 Apr 2024 13:49:41 +0000
Message-ID: <305013.c2066632768@nixpkgs.nixlore.dev>
In-Reply-To: <305013@nixpkgs.nixlore.dev>
References: <305013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305013#issuecomment-2066632768
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed the same issues with `sf` and `vapour`. Here is what I did to get it to build on Github Actions:

```
 terra = pkgs.rPackages.terra.overrideAttrs (attrs: {
   configureFlags = [
        "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
      ];
 });
 sf = pkgs.rPackages.sf.overrideAttrs (attrs: {
   configureFlags = [
        "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
      ];
 });
 vapour = pkgs.rPackages.vapour.overrideAttrs (attrs: {
   configureFlags = [
        "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
      ];
 });
```

Again, if someone with darwin hardware can try, that'd be great :smile: 

These flags are not needed on linux though, and I don't know how to apply these flags on darwin only. They don't prevent building on linux though.
