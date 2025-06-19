From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replaceVarsWith: Have a way to ignore failed replacements
Date: Thu, 19 Jun 2025 19:36:46 +0000
Message-ID: <414865.c2988988983@nixpkgs.nixlore.dev>
In-Reply-To: <414865@nixpkgs.nixlore.dev>
References: <414865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414865#issuecomment-2988988983
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reminder that you do have access to the same `substitute*` functions in the stdenv, and you can concoct whatever you need to do using those.

```nix
runCommand "replacements" { files = ./dir; } ''
for f in $(find $files -type f); do
  substituteInPlace $f --replace-silent x y
done
''
```

... or something similar.

I'm really loathe to make a general purpose facility, because I don't see a use in nixpkgs for it that isn't better served with a patch file and replacements. A good number of derivations use something like the loop above to do broad replacements, though I wish they didn't, as it makes doing upgrades liable to break in subtle ways.
