From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: deprecate accidental `lib.types` aliases
Date: Tue, 10 Jun 2025 19:52:11 +0000
Message-ID: <415666.r2914847863@nixpkgs.nixlore.dev>
In-Reply-To: <415666@nixpkgs.nixlore.dev>
References: <415666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415666#pullrequestreview-2914847863
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I went looking to see how formats is used.

```
$ rg -wo 'formats\.\w+' --no-filename | sort | uniq -c | sort -rh
    129 formats.yaml
    124 formats.json
     97 formats.toml
     89 formats.ini
     20 formats.keyValue
     14 formats.iniWithGlobalSection
     11 formats.hocon
     11 formats.elixirConf
     10 formats.text
     10 formats.dataclass
      9 formats.javaProperties
      7 formats.php
      7 formats.libconfig
      6 formats.nix
      5 formats.c
      4 formats.asn1
      4 formats.add_parser
      3 formats.xml
      3 formats.pythonVars
      3 formats.lua
      3 formats.cdn
      2 formats.systemd
      2 formats.nrbf
      1 formats.yaml_1_1
      1 formats.tone_stream
      1 formats.sndfile
      1 formats.png
      1 formats.passthru
      1 formats.native_file
      1 formats.local_stream
      1 formats.gitIni
```

We should deprecate every item that was accidentally added.
