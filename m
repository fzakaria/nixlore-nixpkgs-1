From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.systems.inspect.patternLogicalAnd: incorrect behavior
Date: Fri, 09 May 2025 06:11:28 +0000
Message-ID: <405487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405487
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following expression

```nix
with lib.systems.inspect;
with lib.systems.inspect.patterns;
(patternLogicalAnd isLittleEndian isMips) == [ isMips ] && (patternLogicalAnd isMips isLittleEndian) == [ isLittleEndian ]
```

evaluates to true, which seems unexpected.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405487
