From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Yaml timestamp strings are no longer quoted
Date: Thu, 07 Nov 2024 22:02:41 +0000
Message-ID: <354336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354336
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The recent remarshal update #348098 has changed how yaml timestamp strings are generated. Given the following Nix expression:
```nix
{ time = "22:30:00"; }
```
On 18536bf04cd71abd345f9579158841376fdd0c5a it's generated as
```yaml
time: '22:30:00'
```
Whilst on 4aa36568d413aca0ea84a1684d2d46f55dbabad7 it's generated as
```yaml
time: 22:30:00
```
I generate my Home Assistant config using Nix and this breaks the configuration in various places. For example, Adaptive Lighting expects a string of the form HH:MM:SS for `sunset_time` but, because it's unquoted in the generated yaml, Home Assistant interprets it as a timestamp and converts it to seconds since midnight.

I've tried quoting the timestamps in Nix but this just results in the yaml generator double quoting the strings.

### Steps To Reproduce
```nix
with import <nixpkgs> { };
let
  before =
    (import (fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/18536bf04cd71abd345f9579158841376fdd0c5a.tar.gz";
    }) { }).formats.yaml { };

  after =
    (import (fetchTarball {
      url = "https://github.com/NixOS/nixpkgs/archive/4aa36568d413aca0ea84a1684d2d46f55dbabad7.tar.gz";
    }) { }).formats.yaml { };

  testCase = {
    time = "22:30:00";
  };
in
pkgs.runCommand "yaml-timestamp-test" { } ''
  cat ${before.generate "before.yaml" testCase} >> $out
  cat ${after.generate "after.yaml" testCase} >> $out
''
```
### Expected behavior
That it's possible to generate the following yaml with Nix:
```yaml
time: '22:30:00'
```
### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@mweinelt

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354336
