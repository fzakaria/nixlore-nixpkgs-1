From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XPath shebang issue
Date: Mon, 15 Jan 2024 09:13:19 +0000
Message-ID: <281094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281094
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
XPath is unusable because the shebang is too long (2111 char long) and the shebang limit is 128 char long.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p perl538Packages.XMLXPath

```
> nix-shell -p  perl538Packages.XMLXPath
$ xpath
/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin/env: ‘perl -I/nix/store/27pgb7ivs59l47r2mv25x75rcxsafvas-perl-5.36.1/lib/perl5/site_perl -I/nix/store/lns9liwqmm12flxbvkl3rzwy8jwrhy3g-perl5.36.1-Path-Tiny-0.144/lib/perl5/site_perl -I/nix/stor’: No such file or directory
/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin/env: use -[v]S to pass options in shebang lines
```


### Expected behavior

XPath command should work :)

### Additional context

```
❯ type xpath
xpath is /nix/store/1x6w8ni89z9ncpy0syi3zmll8fs2blp9-ops-team-cli/bin/xpath
❯ head /nix/store/1x6w8ni89z9ncpy0syi3zmll8fs2blp9-ops-team-cli/bin/xpath
#!/nix/store/zx8aqgdy735qzk81glfwil6mbi6ddqb1-coreutils-9.4/bin/env perl -I/nix/store/fx9hkrym88ahxkibcqnkl8907vakbqvg-perl-5.38.2/lib/perl5/site_perl -I/nix/store/cwk0zhppjbrp8sznp8098c0wbzlcaab0-perl5.38.2-Path-Tiny-0.144/lib/perl5/site_perl -I/nix/store/f3i8wvfcyc2frlbqj1mfafa4gchwzga0-perl5.38.2-XML-Parser-2.46/lib/perl5/site_perl -I/nix/store/p3prcg9i4lynqzwccipygw5n69gz5kyp-perl5.38.2-libwww-perl-6.72/lib/perl5/site_perl -I/nix/store/l6g3kx3i7skvsrxj8y77a765aswhcy9a-perl5.38.2-File-Listing-6.16/lib/perl5/site_perl -I/nix/store/7z9zwacywgbr2zsayl4ai1xg4bgp8rjr-perl5.38.2-HTTP-Date-6.06/lib/perl5/site_perl -I/nix/store/vavq0sa92zk3d11a003mklwhdk6y9c8v-perl5.38.2-TimeDate-2.33/lib/perl5/site_perl -I/nix/store/aqzc82sj1axyr1wm4qgaa1waf4dywrj4-perl5.38.2-HTML-Parser-3.81/lib/perl5/site_perl -I/nix/store/njbcqnq1pfk6sgvc0cwv3n8vs4csjvdi-perl5.38.2-HTML-Tagset-3.20/lib/perl5/site_perl -I/nix/store/y5vx4vy1r92djr5i1sn9rl105rzyfyrd-perl5.38.2-HTTP-Message-6.45/lib/perl5/site_perl -I/nix/store/z81v3kzyvfiif8bsa5bk4ggvv3wkwyjx-perl5.38.2-Clone-0.46/lib/perl5/site_perl -I/nix/store/hflrr0nansjymlffgxgbrzjq8zd6qzby-perl5.38.2-Encode-Locale-1.05/lib/perl5/site_perl -I/nix/store/wkzlq4zk3ijp2a4z7ch0q99va025avch-perl5.38.2-IO-HTML-1.004/lib/perl5/site_perl -I/nix/store/gjha0g0aym3cvhsl9ziwi7k4xky771cq-perl5.38.2-LWP-MediaTypes-6.04/lib/perl5/site_perl -I/nix/store/nf59cfi4sdx74h7w6yj9n4pn0b4bw64j-perl5.38.2-URI-5.21/lib/perl5/site_perl -I/nix/store/54iayy39rl93hbml1kbzsixxn5a8snn1-perl5.38.2-HTTP-Cookies-6.10/lib/perl5/site_perl -I/nix/store/d8239psdwkvsch4drid2622ax2rvs9lh-perl5.38.2-HTTP-CookieJar-0.014/lib/perl5/site_perl -I/nix/store/2l2av5593942z7mjzwz7vpj1v9snv0r9-perl5.38.2-HTTP-Negotiate-6.01/lib/perl5/site_perl -I/nix/store/25vi87w6wjjsyn81b6bjwdkm9a14iski-perl5.38.2-Net-HTTP-6.23/lib/perl5/site_perl -I/nix/store/vyag8p43p32gvbhh064hdcrnvsn4xvwy-perl5.38.2-Try-Tiny-0.31/lib/perl5/site_perl -I/nix/store/axrjyscrkaxf5lqa0dlxp06v91d9s4kj-perl5.38.2-WWW-RobotRules-6.02/lib/perl5/site_perl -I/nix/store/l3b1zb53bxzgpn02j7s0q63254hpjxsv-perl5.38.2-XML-XPath-1.48/lib/perl5/site_perl

use strict;
[...]
```

### Notify maintainers

@eelcovisser 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 23.11 (Tapir), 23.11.2774.3dc440faeee9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - channels(alex): `"nixos-unstable, nixpkgs-unstable, nixuns"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281094
