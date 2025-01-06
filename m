From: "athyfr" <athyfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module request: services.speechd configuration options
Date: Mon, 06 Jan 2025 19:29:23 +0000
Message-ID: <371533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371533
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Currently, there is no declarative _configuration_ for speechd implemented in Nix.

However, it has plenty of configuration that could be implemented declaratively in Nix.

Here's my list of reasonable options, based on [the documentation.](https://github.com/brailcom/speechd/blob/master/config/speechd.conf)

1. `inet_socket`

Speech dispatcher has an option to be hosted on a web socket. There is plenty to be configured here.
```
services.speechd.inetSocket = {
  enable = true; # boolean
  port = 6560; # The port to share on
  localhostAccessOnly = true; # Whether to only share on the localhost
};
```
2. Default voice options
```
services.speechd.voice = {
  rate = 0;
  pitch = 0;
  pitchRange = 0;
  volume = 100;
  voiceType = "MALE1";
  language = "en_US";
};
```
3. Text parsing details

_I know I would like to have these options exposed. Issues are often found in how it says things, so I (and likely others) will want to be able to correct those things._
```
services.speechd.parsing = {
  punctuationMode = "none"; # Maps to DefaultPunctuationMode (can be "none", "some" or "all")

  capLetRecognition = "none"; # Maps to DefaultCapLetRecognition (can be "spell", "icon" or "none")

  spelling = false; # Maps to DefaultSpelling (Off or On)

  preprocessing = {
    symbols = "char"; # Maps to SymbolsPreproc and can be set to "no", "none", "all or "char"
    files = [         # This maps to SymbolsPreprocFile, and the order matters. It defines the preprocessing files to be loaded.
      "gender-neutral.dic"
      "font-variants.dic"
      "symbols.dic"
      "emojis.dic"
      "orca.dic"
      "orca-chars.dic"
      "symbols-fallback.dic"
    ];
  };
};
```
4. Engine modules

This way, other TTS engines could be added to the configuration, (such as flite).
```
services.speechd.modules = {
  espeak = { # The name parameter can default to the name put here.
    name = "espeak";
    package = pkgs.sd-espeak; # These would need to be packaged.
    config = { # If excluded, a default could be pulled from speechd (these exist.)
      # This could be automatically generated to the .conf format
      # (I'm sure there's a Nix module for that.)
    };
  };
};
```
5. Excluded options

In the list above, I've excluded a few options. For users who want to change them, `services.speechd.extraOptions` (or similar) could be included.

Excluded options:

- The `Timeout` option - Not necessary.
- The logging options - Not necessary.
- The audio configuration - This could be set-up to be handled automatically by Nix. (Based on configured system-wide audio configuration)

## Notify maintainers

@berce
@jtojnar

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371533
