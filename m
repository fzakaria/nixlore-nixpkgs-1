From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.cli.toGnuCommandLine: no way to quote arguments
Date: Sun, 12 Jan 2025 21:26:34 +0000
Message-ID: <373291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373291
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is primarily notes to myself, as I plan on implementing this when I get around to it.
## Issue description

Currently, `toGnuCommandLine` with default settings will take an attrset like this: 
```nix
{
  foo = "bar";
}
```
And turn it into: 
```nix
''
  --foo bar
''
```
(I'm using multiline strings to differentiate from some literal double quotes later on)

When `optionValueSeparator` is set to something, it will use a separator instead of a space. For example, setting `optionValueSeparator` to "=", you would instead get:
```nix
''
--foo=bar
''
```
However, there's no option to enable behavior like this: 
```nix
''
--foo="bar"
''
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373291
