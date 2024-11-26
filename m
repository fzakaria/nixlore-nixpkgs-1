From: "MacDefender" <MacDefender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: gqmqtt
Date: Tue, 26 Nov 2024 14:31:35 +0000
Message-ID: <359302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359302
X-GitHub-Login: MacDefender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

USB serial to MQTT bridge for GQ GMC-500+ Geiger Counter

## Metadata

* homepage URL:
* source URL: https://github.com/klumw/gqmqtt
* license: Apache-2.0
* platforms: unix, linux, darwin, ...

## Additional notes
I've managed to add it to my own installation with a default.nix file with the following content. I just startet using nix(-darwin) a few weeks ago and this might be wrong/incorrect in many ways. Maybe others love to use gqmqtt too so having it as a normal package might be good.
```
  { pkgs ? import <nixpkgs> {} }:
   pkgs.stdenv.mkDerivation {
     pname = "gqmqtt";
     version = "0.2.0-alpha";
     src = pkgs.fetchFromGitHub {
       owner = "klumw";
       repo = "gqmqtt";
       rev = "v0.2.0-alpha";
       sha256 = "4FV2Z3eow69v/Z6sfVfJew/N8ceiXX+JtvLidmiysPk=";
     };
     preConfigure = ''
        export HOME=$(mktemp -d)
    '';
     buildInputs = [ pkgs.go ];
     buildPhase = ''
         go build -o gqmqtt
     '';
     installPhase = ''
       mkdir -p $out/bin
       cp  gqmqtt $out/bin
     '';
   }

```
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359302
