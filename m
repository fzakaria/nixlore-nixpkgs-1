From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.primp: 0.6.5 -> 0.12.0
Date: Sun, 09 Feb 2025 21:37:55 +0000
Message-ID: <379881.c2646611952@nixpkgs.nixlore.dev>
In-Reply-To: <379881@nixpkgs.nixlore.dev>
References: <379881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379881#issuecomment-2646611952
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > `boring-ssl` fails with:
> > > > ```
> > > > mkdir: cannot create directory 'build': File exists
> > > > ```
> > > 
> > > 
> > > I'm not calling `mkdir` on `build`. I would need to get on a Darwin to fix this.
> > 
> > 
> > It is probably because of the `BUILD` file: https://github.com/google/boringssl/blob/44b3df6f03d85c901767250329c571db405122d5/BUILD
> 
> If you have an idea on how to fix it, please let me know.

```nix
{
  # Remove bazel specific build file to make way for build directory
  # This is a problem on Darwin because of case-insensitive filesystem
  preBuild = (lib.optionalString (stdenv.isDarwin) ''
    rm BUILD
  '') + oa.preBuild;
}
```
