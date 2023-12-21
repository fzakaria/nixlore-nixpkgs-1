From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqitchPg does not work on NixOS 23.11
Date: Thu, 21 Dec 2023 16:00:58 +0000
Message-ID: <275647.c1866560251@nixpkgs.nixlore.dev>
In-Reply-To: <275647@nixpkgs.nixlore.dev>
References: <275647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275647#issuecomment-1866560251
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you reproduce if:

- you add the following in your `configuration.nix`:
  ```nix
  i18n = {
    defaultLocale = "en_US.UTF-8";
    supportedLocales = [
      "C.UTF-8/UTF-8"
      "en_US.UTF-8/UTF-8"
      "en_GB.UTF-8/UTF-8"
      "nb_NO.UTF-8/UTF-8"
    ];
  };
  ```
- rebuild your configuration
- test:
  ```bash
  [root@mymachine:~]# sqitch --version
  .sqitch-wrapped (App::Sqitch) v1.4.0

  [root@mymachine:~]# LC_NUMERIC="en_US.UTF-8" sqitch --version
  .sqitch-wrapped (App::Sqitch) v1.4.0

  [root@mymachine:~]# LC_NUMERIC="en_GB.UTF-8" sqitch --version
  .sqitch-wrapped (App::Sqitch) v1.4.0

  [root@mymachine:~]# LC_NUMERIC="nb_NO.UTF-8" sqitch --version
  Constants from lexical variables potentially modified elsewhere are no longer permitted at /nix/store/afz9z2iczjx13i66ymwwinwp2zvgc1ck-perl-5.38.0/lib/perl5/5.38.0/constant.pm line 41.
  BEGIN failed--compilation aborted at /nix/store/afz9z2iczjx13i66ymwwinwp2zvgc1ck-perl-5.38.0/lib/perl5/5.38.0/constant.pm line 45.
  Compilation failed in require at /nix/store/afz9z2iczjx13i66ymwwinwp2zvgc1ck-perl-5.38.0/lib/perl5/5.38.0/Getopt/Long.pm line 222.
  BEGIN failed--compilation aborted at /nix/store/afz9z2iczjx13i66ymwwinwp2zvgc1ck-perl-5.38.0/lib/perl5/5.38.0/Getopt/Long.pm line 222.
  Compilation failed in require at /nix/store/f18qfbr6y94k43g7nija4rhvg1xjnggr-perl5.38.0-App-Sqitch-1.4.0/lib/perl5/site_perl/5.38.0/App/Sqitch.pm line 9.
  BEGIN failed--compilation aborted at /nix/store/f18qfbr6y94k43g7nija4rhvg1xjnggr-perl5.38.0-App-Sqitch-1.4.0/lib/perl5/site_perl/5.38.0/App/Sqitch.pm line 9.
  Compilation failed in require at /nix/store/bij7i7q4bwy5jr0a5kyb85hq9awnj8gv-sqitch-pg-1.4.0/bin/.sqitch-wrapped line 13.
  BEGIN failed--compilation aborted at /nix/store/bij7i7q4bwy5jr0a5kyb85hq9awnj8gv-sqitch-pg-1.4.0/bin/.sqitch-wrapped line 13.
  ```
