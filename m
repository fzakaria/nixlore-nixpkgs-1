From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib: make tomlFormat.generate convert nix multiline string into toml multiline string instead of simple string
Date: Tue, 03 Jun 2025 21:06:47 +0000
Message-ID: <413061.c2937206011@nixpkgs.nixlore.dev>
In-Reply-To: <413061@nixpkgs.nixlore.dev>
References: <413061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413061#issuecomment-2937206011
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I want to set the following string in my jujutsu config:

```toml
draft_commit_description = """
concat(
  coalesce(description, default_commit_description, "\n"),
  surround(
    "\nJJ: This commit contains the following changes:\n", "",
    indent("JJ:     ", diff.stat(72)),
  ),
  "\nJJ: ignore-rest\n",
  diff.git(),
)
"""
```

The home-manager module allow me to set the attribute, but even if I use multilines string in nix side using the double single quote `''`, it's converted to a toml single line string with a bunch of `\n` instead of the actual multilines string.
