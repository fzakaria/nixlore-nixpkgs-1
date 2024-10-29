From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signing-party: caff fails at runtime
Date: Tue, 29 Oct 2024 14:07:05 +0000
Message-ID: <352117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352117
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`caff`, part of the `signing-party` package, fails at runtime. `caff --help` is enough to trigger the failure:
```
$ caff --help
Can't locate Sub/HandlesVia.pm in @INC (you may need to install the Sub::HandlesVia module) (@INC entries checked: /nix/store/pdd091cqx66pi7wdp2arg5w0srr700y9-perl5.38.2-Text-Template-1.61/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/pdd091cqx66pi7wdp2arg5w0srr700y9-perl5.38.2-Text-Template-1.61/lib/perl5/site_perl/5.38.2 /nix/store/pdd091cqx66pi7wdp2arg5w0srr700y9-perl5.38.2-Text-Template-1.61/lib/perl5/site_perl /nix/store/i7y3v8zy7svgh4p3m8jy29s8d6qbc891-perl5.38.2-MIME-tools-5.509/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/i7y3v8zy7svgh4p3m8jy29s8d6qbc891-perl5.38.2-MIME-tools-5.509/lib/perl5/site_perl/5.38.2 /nix/store/i7y3v8zy7svgh4p3m8jy29s8d6qbc891-perl5.38.2-MIME-tools-5.509/lib/perl5/site_perl /nix/store/4dgd6dvcmac315b72ylqz3368s32m0rb-perl5.38.2-MailTools-2.21/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/4dgd6dvcmac315b72ylqz3368s32m0rb-perl5.38.2-MailTools-2.21/lib/perl5/site_perl/5.38.2 /nix/store/4dgd6dvcmac315b72ylqz3368s32m0rb-perl5.38.2-MailTools-2.21/lib/perl5/site_perl /nix/store/j7gg55lfga9nkwqyvg8fc2qrfz0wr78q-perl5.38.2-TimeDate-2.33/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/j7gg55lfga9nkwqyvg8fc2qrfz0wr78q-perl5.38.2-TimeDate-2.33/lib/perl5/site_perl/5.38.2 /nix/store/j7gg55lfga9nkwqyvg8fc2qrfz0wr78q-perl5.38.2-TimeDate-2.33/lib/perl5/site_perl /nix/store/i4vykl601j2s4hsqh4i023wlnzmda4sh-perl5.38.2-Net-IDN-Encode-2.500/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/i4vykl601j2s4hsqh4i023wlnzmda4sh-perl5.38.2-Net-IDN-Encode-2.500/lib/perl5/site_perl/5.38.2 /nix/store/i4vykl601j2s4hsqh4i023wlnzmda4sh-perl5.38.2-Net-IDN-Encode-2.500/lib/perl5/site_perl /nix/store/dsmgg8lmrblk74w3imbjmvkyarvvcjs2-perl5.38.2-strictures-2.000006/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/dsmgg8lmrblk74w3imbjmvkyarvvcjs2-perl5.38.2-strictures-2.000006/lib/perl5/site_perl/5.38.2 /nix/store/dsmgg8lmrblk74w3imbjmvkyarvvcjs2-perl5.38.2-strictures-2.000006/lib/perl5/site_perl /nix/store/dlc2a0dzdpfgw3kfs4n5436pmpw6g0ws-perl5.38.2-Class-Method-Modifiers-2.15/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/dlc2a0dzdpfgw3kfs4n5436pmpw6g0ws-perl5.38.2-Class-Method-Modifiers-2.15/lib/perl5/site_perl/5.38.2 /nix/store/dlc2a0dzdpfgw3kfs4n5436pmpw6g0ws-perl5.38.2-Class-Method-Modifiers-2.15/lib/perl5/site_perl /nix/store/g9d7rd5z711bxv0w5fdpfibd1frfnj92-perl5.38.2-Data-Perl-0.002011/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/g9d7rd5z711bxv0w5fdpfibd1frfnj92-perl5.38.2-Data-Perl-0.002011/lib/perl5/site_perl/5.38.2 /nix/store/g9d7rd5z711bxv0w5fdpfibd1frfnj92-perl5.38.2-Data-Perl-0.002011/lib/perl5/site_perl /nix/store/2hd50nk3y1gffw50d8467zbrsac49k4x-perl5.38.2-Devel-GlobalDestruction-0.14/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/2hd50nk3y1gffw50d8467zbrsac49k4x-perl5.38.2-Devel-GlobalDestruction-0.14/lib/perl5/site_perl/5.38.2 /nix/store/2hd50nk3y1gffw50d8467zbrsac49k4x-perl5.38.2-Devel-GlobalDestruction-0.14/lib/perl5/site_perl /nix/store/afxawka65c4xc7b1a88gj484x3mzxxw5-perl5.38.2-Exporter-Tiny-1.006002/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/afxawka65c4xc7b1a88gj484x3mzxxw5-perl5.38.2-Exporter-Tiny-1.006002/lib/perl5/site_perl/5.38.2 /nix/store/afxawka65c4xc7b1a88gj484x3mzxxw5-perl5.38.2-Exporter-Tiny-1.006002/lib/perl5/site_perl /nix/store/fsbsr2f8ks7saaqjz0igb9fsq4pj8xgc-perl5.38.2-GnuPG-Interface-1.03/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/fsbsr2f8ks7saaqjz0igb9fsq4pj8xgc-perl5.38.2-GnuPG-Interface-1.03/lib/perl5/site_perl/5.38.2 /nix/store/fsbsr2f8ks7saaqjz0igb9fsq4pj8xgc-perl5.38.2-GnuPG-Interface-1.03/lib/perl5/site_perl /nix/store/ajcqdi5x32bqqw0b0w04bp93alnbxxl8-perl5.38.2-List-MoreUtils-0.430/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/ajcqdi5x32bqqw0b0w04bp93alnbxxl8-perl5.38.2-List-MoreUtils-0.430/lib/perl5/site_perl/5.38.2 /nix/store/ajcqdi5x32bqqw0b0w04bp93alnbxxl8-perl5.38.2-List-MoreUtils-0.430/lib/perl5/site_perl /nix/store/6xxnrjpw1y342c7r0w1kyndps5x21cya-perl5.38.2-Module-Runtime-0.016/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/6xxnrjpw1y342c7r0w1kyndps5x21cya-perl5.38.2-Module-Runtime-0.016/lib/perl5/site_perl/5.38.2 /nix/store/6xxnrjpw1y342c7r0w1kyndps5x21cya-perl5.38.2-Module-Runtime-0.016/lib/perl5/site_perl /nix/store/1k9whi20izpf4q4xay4xlhsclj61zfx3-perl5.38.2-Moo-2.005005/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/1k9whi20izpf4q4xay4xlhsclj61zfx3-perl5.38.2-Moo-2.005005/lib/perl5/site_perl/5.38.2 /nix/store/1k9whi20izpf4q4xay4xlhsclj61zfx3-perl5.38.2-Moo-2.005005/lib/perl5/site_perl /nix/store/hv27gs5glw1x30m2q7wy2bs92990fzqx-perl5.38.2-MooX-HandlesVia-0.001009/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/hv27gs5glw1x30m2q7wy2bs92990fzqx-perl5.38.2-MooX-HandlesVia-0.001009/lib/perl5/site_perl/5.38.2 /nix/store/hv27gs5glw1x30m2q7wy2bs92990fzqx-perl5.38.2-MooX-HandlesVia-0.001009/lib/perl5/site_perl /nix/store/96375n7zr2383ahdv67xzxnifnjz5iz7-perl5.38.2-MooX-late-0.100/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/96375n7zr2383ahdv67xzxnifnjz5iz7-perl5.38.2-MooX-late-0.100/lib/perl5/site_perl/5.38.2 /nix/store/96375n7zr2383ahdv67xzxnifnjz5iz7-perl5.38.2-MooX-late-0.100/lib/perl5/site_perl /nix/store/ia7pbbk9y519rj1rjn6ikkssb8x057fm-perl5.38.2-Role-Tiny-2.002004/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/ia7pbbk9y519rj1rjn6ikkssb8x057fm-perl5.38.2-Role-Tiny-2.002004/lib/perl5/site_perl/5.38.2 /nix/store/ia7pbbk9y519rj1rjn6ikkssb8x057fm-perl5.38.2-Role-Tiny-2.002004/lib/perl5/site_perl /nix/store/bnclr698n83l62isp6qf7f8psfb5mwll-perl5.38.2-Sub-Exporter-Progressive-0.001013/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/bnclr698n83l62isp6qf7f8psfb5mwll-perl5.38.2-Sub-Exporter-Progressive-0.001013/lib/perl5/site_perl/5.38.2 /nix/store/bnclr698n83l62isp6qf7f8psfb5mwll-perl5.38.2-Sub-Exporter-Progressive-0.001013/lib/perl5/site_perl /nix/store/0zrhbkyrv3mpbqifpn2c1dpbv3w0x6yg-perl5.38.2-Sub-Quote-2.006008/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/0zrhbkyrv3mpbqifpn2c1dpbv3w0x6yg-perl5.38.2-Sub-Quote-2.006008/lib/perl5/site_perl/5.38.2 /nix/store/0zrhbkyrv3mpbqifpn2c1dpbv3w0x6yg-perl5.38.2-Sub-Quote-2.006008/lib/perl5/site_perl /nix/store/y886qbkv5n3sdq38p6h0zr7dhb497lg1-perl5.38.2-Type-Tiny-2.004000/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/y886qbkv5n3sdq38p6h0zr7dhb497lg1-perl5.38.2-Type-Tiny-2.004000/lib/perl5/site_perl/5.38.2 /nix/store/y886qbkv5n3sdq38p6h0zr7dhb497lg1-perl5.38.2-Type-Tiny-2.004000/lib/perl5/site_perl /nix/store/5ydyzdwlar4ssmhfjg154dy2s2bbyhj3-perl-5.38.2/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/5ydyzdwlar4ssmhfjg154dy2s2bbyhj3-perl-5.38.2/lib/perl5/site_perl/5.38.2 /nix/store/5ydyzdwlar4ssmhfjg154dy2s2bbyhj3-perl-5.38.2/lib/perl5/5.38.2/x86_64-linux-thread-multi /nix/store/5ydyzdwlar4ssmhfjg154dy2s2bbyhj3-perl-5.38.2/lib/perl5/5.38.2) at /nix/store/96375n7zr2383ahdv67xzxnifnjz5iz7-perl5.38.2-MooX-late-0.100/lib/perl5/site_perl/5.38.2/MooX/late.pm line 81.
BEGIN failed--compilation aborted at /nix/store/fsbsr2f8ks7saaqjz0igb9fsq4pj8xgc-perl5.38.2-GnuPG-Interface-1.03/lib/perl5/site_perl/5.38.2/GnuPG/Interface.pm line 16.
Compilation failed in require at /nix/store/8jiwfhxsmg46yjwql0xhz556f2ikl7iz-signing-party-2.11/bin/.caff-wrapped line 427.
BEGIN failed--compilation aborted at /nix/store/8jiwfhxsmg46yjwql0xhz556f2ikl7iz-signing-party-2.11/bin/.caff-wrapped line 427.

```
### Notify maintainers

* @primeos

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.05 (Uakari), 24.05.5993.cd3e8833d706`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - channels(b): `"nix-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352117
