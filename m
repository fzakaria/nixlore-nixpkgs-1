From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: support bundler 2.6 checksums / make gemset.nix obsolete
Date: Fri, 10 Jan 2025 08:33:51 +0000
Message-ID: <372597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372597
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Tracking description

Bundler supports writing checksums into the Gemfile.lock, therefore making the gemset.nix obsolete.

#### Reference Issue(s)/PR(s)
- https://github.com/rubygems/rubygems/issues/3379
- https://github.com/rubygems/rubygems/pull/7217 (manual enablement through bundler 2.5)

#### Additional context
A first version of checksums (to enable manually) was published as part of bundler 2.5, the final version was introduced with bundler 2.6.

Bundler supports writing checksums into the Gemfile.lock, therefore making the gemset.nix obsolete. The checksums are in the following format:

```
GEM
  remote: https://rubygems.org/

CHECKSUMS
  ast (2.4.2) sha256=1e280232e6a33754cde542bc5ef85520b74db2aac73ec14acef453784447cc12
  aws-eventstream (1.3.0) sha256=f1434cc03ab2248756eb02cfa45e900e59a061d7fbdc4a9fd82a5dd23d796d3f

```

If we take ast as an example, the hash is the same which is stored in gemset.nix
```
{
  ast = {
    groups = ["default" "test"];
    platforms = [];
    source = {
      remotes = ["https://rubygems.org/"];
      sha256 = "04nc8x27hlzlrr5c2gn7mar4vdr0apw5xg22wp6m8dx3wqr04a0y";
      type = "gem";
    };
    version = "2.4.2";
  };
```
```
# nix hash to-base32 --type sha256 1e280232e6a33754cde542bc5ef85520b74db2aac73ec14acef453784447cc12
04nc8x27hlzlrr5c2gn7mar4vdr0apw5xg22wp6m8dx3wqr04a0y
```

Can you please support this feature, so either gemset.nix can get obsolete or bundler-env / bundler-app / ... can work without gemset.nix once the CHECKSUMS section is present?

@anthonyroussel @manveru @amarshall @jopejoe1 @sarcasticadmin


Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372597
