From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fim: fix cross / strictDeps build
Date: Sun, 05 Jan 2025 22:57:57 +0000
Message-ID: <370553.c2571779295@nixpkgs.nixlore.dev>
In-Reply-To: <370553@nixpkgs.nixlore.dev>
References: <370553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370553#issuecomment-2571779295
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

new version breaks native compilation. error message suggests to use `substitute` (or `substituteAll`)

```
$ nix-build -A fim
these 2 derivations will be built:
  /nix/store/abf4yr0jwmginynh2mk7vip8q5czq9y0-native-tools.patch.drv
  /nix/store/w2q0r4s43xlzcc0a6bsl1s9xs5sc3wks-fim-0.7.drv
building '/nix/store/abf4yr0jwmginynh2mk7vip8q5czq9y0-native-tools.patch.drv'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Running phase: checkPhase
The following look like unsubstituted Nix identifiers that remain in /nix/store/118rabdw0xy671p8ijsdxnxvn1g7nbxb-native-tools.patch:
@FIM_WANT_CUSTOM_HARDCODED_CONSOLEFONT_TRUE@
@HAVE_RUNNABLE_TESTS_TRUE@
@FIM_WANT_CUSTOM_HARDCODED_CONSOLEFONT_TRUE@
@HAVE_RUNNABLE_TESTS_TRUE@
Use the more precise `substitute` function if this check is in error.
```
