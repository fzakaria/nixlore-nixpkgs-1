From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XPath shebang issue
Date: Wed, 17 Jan 2024 12:43:04 +0000
Message-ID: <281094.c1895735032@nixpkgs.nixlore.dev>
In-Reply-To: <281094@nixpkgs.nixlore.dev>
References: <281094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281094#issuecomment-1895735032
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it's the best move here to add some dependencies because we can't handle it "properly".

I would prefere that the xpath derivation build one wolder with all "dependencies" and we have "only" on directory in the shebang

I mean something like:

```
#!/nix/store/blabla-perl/bin/perl -I/nix/store/foo-XML-XPath/folder_to_be_define/
```

And in the folder `folder_to_be_define` those links:
```
/nix/store/cwk0zhppjbrp8sznp8098c0wbzlcaab0-perl5.38.2-Path-Tiny-0.144/lib/perl5/site_perl
/nix/store/f3i8wvfcyc2frlbqj1mfafa4gchwzga0-perl5.38.2-XML-Parser-2.46/lib/perl5/site_perl
/nix/store/p3prcg9i4lynqzwccipygw5n69gz5kyp-perl5.38.2-libwww-perl-6.72/lib/perl5/site_perl
/nix/store/l6g3kx3i7skvsrxj8y77a765aswhcy9a-perl5.38.2-File-Listing-6.16/lib/perl5/site_perl
/nix/store/7z9zwacywgbr2zsayl4ai1xg4bgp8rjr-perl5.38.2-HTTP-Date-6.06/lib/perl5/site_perl
/nix/store/vavq0sa92zk3d11a003mklwhdk6y9c8v-perl5.38.2-TimeDate-2.33/lib/perl5/site_perl
/nix/store/aqzc82sj1axyr1wm4qgaa1waf4dywrj4-perl5.38.2-HTML-Parser-3.81/lib/perl5/site_perl
/nix/store/njbcqnq1pfk6sgvc0cwv3n8vs4csjvdi-perl5.38.2-HTML-Tagset-3.20/lib/perl5/site_perl
/nix/store/y5vx4vy1r92djr5i1sn9rl105rzyfyrd-perl5.38.2-HTTP-Message-6.45/lib/perl5/site_perl
/nix/store/z81v3kzyvfiif8bsa5bk4ggvv3wkwyjx-perl5.38.2-Clone-0.46/lib/perl5/site_perl
/nix/store/hflrr0nansjymlffgxgbrzjq8zd6qzby-perl5.38.2-Encode-Locale-1.05/lib/perl5/site_perl
/nix/store/wkzlq4zk3ijp2a4z7ch0q99va025avch-perl5.38.2-IO-HTML-1.004/lib/perl5/site_perl
/nix/store/gjha0g0aym3cvhsl9ziwi7k4xky771cq-perl5.38.2-LWP-MediaTypes-6.04/lib/perl5/site_perl
/nix/store/nf59cfi4sdx74h7w6yj9n4pn0b4bw64j-perl5.38.2-URI-5.21/lib/perl5/site_perl
/nix/store/54iayy39rl93hbml1kbzsixxn5a8snn1-perl5.38.2-HTTP-Cookies-6.10/lib/perl5/site_perl
/nix/store/d8239psdwkvsch4drid2622ax2rvs9lh-perl5.38.2-HTTP-CookieJar-0.014/lib/perl5/site_perl
/nix/store/2l2av5593942z7mjzwz7vpj1v9snv0r9-perl5.38.2-HTTP-Negotiate-6.01/lib/perl5/site_perl
/nix/store/25vi87w6wjjsyn81b6bjwdkm9a14iski-perl5.38.2-Net-HTTP-6.23/lib/perl5/site_perl
/nix/store/vyag8p43p32gvbhh064hdcrnvsn4xvwy-perl5.38.2-Try-Tiny-0.31/lib/perl5/site_perl
/nix/store/axrjyscrkaxf5lqa0dlxp06v91d9s4kj-perl5.38.2-WWW-RobotRules-6.02/lib/perl5/site_perl
/nix/store/l3b1zb53bxzgpn02j7s0q63254hpjxsv-perl5.38.2-XML-XPath-1.48/lib/perl5/site_perl
```


BTW why are we using the coreutils env when we could use perl directly ?
What is the point here ?
