From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset.empty` feature request
Date: Tue, 06 May 2025 19:12:10 +0000
Message-ID: <266366.c2855643400@nixpkgs.nixlore.dev>
In-Reply-To: <266366@nixpkgs.nixlore.dev>
References: <266366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266366#issuecomment-2855643400
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's handy to have an empty file for computing a difference only based on a condition, like this:

```
src =
  let
    fs = lib.fileset;
  in
    fs.toSource {
      root = ../.;
      fileset = fs.difference (fs.unions [
          ../src/laut
          ../tests
          ../testkeys
          ../pyproject.toml
          ../LICENSE.md
          ../README.md
        ]) (
          if sign-only then
            ../src/laut/verification
          else
            fs.unions []);
    };
```

This also just worked with `fs.unions []`, but a  `fs.empty` would for sure be more readable.
