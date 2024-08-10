From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] php84: init at 8.4.0alpha1
Date: Sat, 10 Aug 2024 20:56:54 +0000
Message-ID: <324831.c2282275672@nixpkgs.nixlore.dev>
In-Reply-To: <324831@nixpkgs.nixlore.dev>
References: <324831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324831#issuecomment-2282275672
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce, looks like the difference is that tests require ZTS, which fails for some reason:
```ShellSession
$ nix-diff $(nix-instantiate -A php84.extensions.apcu) /nix/store/97wzzn3qm4m0sbs1a8rwf7rwh8f3xpji-php-apcu-5.1.23.drv
- /nix/store/nkisn0jd51kvshvj4y51kdq8lqnd46d1-php-apcu-5.1.23.drv:{out}
+ /nix/store/97wzzn3qm4m0sbs1a8rwf7rwh8f3xpji-php-apcu-5.1.23.drv:{out}
• The input derivation named `php-8.4.0alpha4` differs
  - /nix/store/d7sbh5gx3wsi04jfwd61ilyph0pnm940-php-8.4.0alpha4.drv:{dev}
  + /nix/store/a1fpjby6b62jkmh73v65addfga0lqsjf-php-8.4.0alpha4.drv:{dev}
  • The set of input derivation names do not match:
      + apache-httpd-2.4.62
  • The environments do not match:
      buildInputs=''
      /nix/store/vj24v820wgahp8v8zys2gh4r7929rq57-pcre2-10.44-dev /nix/store/v5iqpidgngl4wrm2j0a198803qg2y247-libxml2-2.13.3-dev /nix/store/76g3ni9yfl7fjkz8m2fa20qsmq8i8vij-apache-httpd-2.4.62 /nix/store/8mj87xvw7fp4q259a8nn45fq6gx9zxb2-libargon2-20190702 /nix/store/3944pvqb1myhck3phdvbzf5znkaz77i9-systemd-256.4-dev /nix/store/9rmilswvkcwbkl2jy0indm9gvn65ijgd-valgrind-3.23.0-dev
  ''
      configureFlags=''
      --disable-all --with-external-pcre=/nix/store/vj24v820wgahp8v8zys2gh4r7929rq57-pcre2-10.44-dev --enable-fpm --with-pear --enable-xml --with-libxml --enable-phar --with-apxs2=/nix/store/j8mbic5wavrh0wh9pckw48wymly45m8i-apache-httpd-2.4.62-dev/bin/apxs --with-password-argon2=/nix/store/8mj87xvw7fp4q259a8nn45fq6gx9zxb2-libargon2-20190702 --with-fpm-systemd --with-valgrind=/nix/store/9rmilswvkcwbkl2jy0indm9gvn65ijgd-valgrind-3.23.0-dev --enable-zts PROG_SENDMAIL=/nix/store/3b2bib0b4794jvkvw5f6g5kw24glg94p-system-sendmail-1.0/bin/sendmail
  ''
```
Looks like the failing test just returns `false` for all values:

Test output diff
```ShellSession
$ cat /tmp/nix-build-php-apcu-5.1.23.drv-0/build/source/tests/apc54_014.diff
001- bool(true)
002- string(3) "123"
003- bool(true)
004- string(3) "123"
005- bool(true)
006- string(3) "123"
007- bool(true)
008- string(3) "123"
009- bool(true)
010- string(3) "123"
011- bool(true)
012- string(3) "123"
013- bool(true)
014- string(3) "123"
015- bool(true)
016- string(3) "123"
017- bool(true)
018- string(3) "123"
019- bool(true)
020- string(3) "123"
021- bool(true)
022- string(3) "123"
023- bool(true)
024- string(3) "123"
025- bool(true)
026- string(3) "123"
027- bool(true)
028- string(3) "123"
029- bool(true)
030- string(3) "123"
031- bool(true)
032- string(3) "123"
033- bool(true)
034- string(3) "123"
035- bool(true)
036- string(3) "123"
037- bool(true)
038- string(3) "123"
039- bool(true)
040- string(3) "123"
041- bool(true)
042- string(3) "123"
043- bool(true)
044- string(3) "123"
045- bool(true)
046- string(3) "123"
047- bool(true)
048- string(3) "123"
049- bool(true)
050- string(3) "123"
051- bool(true)
052- string(3) "123"
053- bool(true)
054- string(3) "123"
055- bool(true)
056- string(3) "123"
057- bool(true)
058- string(3) "123"
059- bool(true)
060- string(3) "123"
001+ bool(false)
002+ bool(false)
003+ bool(false)
004+ bool(false)
005+ bool(false)
006+ bool(false)
007+ bool(false)
008+ bool(false)
009+ bool(false)
010+ bool(false)
011+ bool(false)
012+ bool(false)
013+ bool(false)
014+ bool(false)
015+ bool(false)
016+ bool(false)
017+ bool(false)
018+ bool(false)
019+ bool(false)
020+ bool(false)
021+ bool(false)
022+ bool(false)
023+ bool(false)
024+ bool(false)
025+ bool(false)
026+ bool(false)
027+ bool(false)
028+ bool(false)
029+ bool(false)
030+ bool(false)
     done
```
But the test is not supposed to run:

https://github.com/krakjoe/apcu/blob/2b0e77929196553cce926f93c5c5cf61f46022d2/tests/apc54_014.phpt#L6

Apparently, `PHP_ZTS` constant now contains `true` instead of `1` so the strict comparison that would skip the test fails.

Edit: Opened a fix https://github.com/krakjoe/apcu/pull/511
