From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debsigs: Add dependency 'ar' and fix path
Date: Sat, 17 May 2025 13:26:50 +0000
Message-ID: <407857.r2848281549@nixpkgs.nixlore.dev>
In-Reply-To: <407857@nixpkgs.nixlore.dev>
References: <407857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407857#pullrequestreview-2848281549
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for your contribution!

Using `binutils.bintools` instead of `binutils` includes fewer things in the closure, which is good. We don't really need the wrapper since we already call `ar` directly. Makes sense to me.

This is the new closure:
```diff
$ diff <(nix-store --query --requisites $(nix build --print-out-paths --no-link nixpkgs/master#debsigs)) <(nix-store --query --requisites $(nix build --print-out-paths --no-link github:pmembrey/nixpkgs/debsigs-add-dep-and-fix-path#debsigs))
4d3
< /nix/store/fhza62gkyw0mp1h2zls6pl1832zjjf26-libiconv-109
6a6
> /nix/store/fhza62gkyw0mp1h2zls6pl1832zjjf26-libiconv-109
17c17,21
< /nix/store/j9ap5w81nrg767vhzw2766gzsvhi8mg2-perl5.40.0-debsigs-0.2.2
---
> /nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37
> /nix/store/7bq7d8zyzfshsgbc9zbb5v5a1bh8230f-gettext-0.22.5
> /nix/store/8q83pgxlzhxhrkjp5ssnbn85aymdyxph-binutils-2.44-lib
> /nix/store/ng37v6bzq3by7s3z2jhcml7jd1jay1xy-binutils-2.44
> /nix/store/12bzqaklmma0fii77s6vw3nzxdcfrj7i-perl5.40.0-debsigs-0.2.2
```

Reviewed-by: usertam <usertam@users.noreply.github.com>
