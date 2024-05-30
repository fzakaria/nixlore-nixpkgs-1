From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superfluous use of `finalAttrs.{pname,version}` introducing overriding traps
Date: Thu, 30 May 2024 09:14:17 +0000
Message-ID: <310373.c2139117337@nixpkgs.nixlore.dev>
In-Reply-To: <310373@nixpkgs.nixlore.dev>
References: <310373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2139117337
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i believe we should be thinking of `version` with `rev` in the same way as we do `pname` and `repo` as described in https://github.com/NixOS/nixpkgs/issues/277994. this obviously isn't a one to one comparison (`version` is *much* more likely to be related to the `rev` after all), but i think it's important to not equate or tie this two together as they won't always be related. a big example here is with `unstable-` packages

as an alternative - and still keeping with the idea of using inputs - why not place `version` with `src`? like scrumplex said, those are the two main variables maintainers want to reuse. a pattern like so may work well

```nix
{
  stdenv,
  fetchFromGitHub,
  version ? "0.1.0",
  src ? fetchFromGitHub {
    owner = "foobar";
    repo = "foo";
    # here we can reuse `version` like before - or not! `src` and `version` are no longer tied
    # but both are still reusable, overridable, and accessible
    rev = "v${version}";
    hash = "...";
  }
}:
stdenv.mkDerivation {
  pname = "foo";
  inherit version src;
  
  # ...
  
}
```

i don't think this pattern is exactly new either, as i've seen (and used) it a good number of times in flakes to pass `self.rev` or similar
