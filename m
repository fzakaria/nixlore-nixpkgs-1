From: "nonnull-ca" <nonnull-ca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: rtl-sdr-blog
Date: Mon, 08 Jan 2024 15:32:13 +0000
Message-ID: <279621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279621
X-GitHub-Login: nonnull-ca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[rtl-sdr-blog](https://github.com/rtlsdrblog/rtl-sdr-blog) is a fork of [rtl-sdr](https://github.com/osmocom/rtl-sdr) with support for the RTL-SDR-BLOG dongles. The upstream rtl-sdr does not support the RTL-SDR-BLOG-V4. rtl-sdr is [already](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/radio/rtl-sdr/default.nix) packaged.

I'm not sure of the correct way to handle this. Upstream and said fork are mostly compatible for downstream users, but have mildly diverged (+79/-10 commits). For now I have been doing a package override:

```
nixpkgs.config.packageOverrides = pkgs: {
  # Replace rtl-sdr with rtl-sdr-blog, because the vanilla version does not appear to work with the rtl-sdr-blog dongle.
  rtl-sdr = pkgs.rtl-sdr.overrideAttrs (oldAttrs: {
    src = pkgs.fetchFromGitHub {
      owner = "rtlsdrblog";
      repo = "rtl-sdr-blog";
      rev = "V1.3.4";
      hash = "sha256-4Qeawd8V68j9Gfw+AgLXHhiiTpyJM1/eb16AZCTa0Vc=";
    };
  });
};
```

...which 'works', but which forces me to rebuild every downstream package. (And requires manual updates.) (And prevents me from using the vanilla rtl-sdr library without additional work although that is not an issue for me currently.)

**Metadata**

* homepage URL: https://www.rtl-sdr.com/rtl-sdr-quick-start-guide/
* source URL: https://github.com/rtlsdrblog/rtl-sdr-blog
* license: gpl2
* platforms: linux, darwin

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279621
