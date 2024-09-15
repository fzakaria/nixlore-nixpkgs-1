From: "medanisjbara" <medanisjbara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter app build error, Cmake PkgConfig::GTK and graphite2 include missing.
Date: Sun, 15 Sep 2024 17:29:55 +0000
Message-ID: <341147.c2351689763@nixpkgs.nixlore.dev>
In-Reply-To: <341147@nixpkgs.nixlore.dev>
References: <341147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341147#issuecomment-2351689763
X-GitHub-Login: medanisjbara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is indeed a bug ? I thought I'm just too stupid to do this correctly!

For anyone looking for a workaround, here's a temporary solution I have been using:

- Add `pkg-config` and `gtk3` to your `buildInputs`
- `nix develop`
- `flutter clean`
- `flutter run`

Should work with no problems, if you ignore the repetitive warning on the first run, which seems to only appear in the first run.

The warning is as follows
```
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
```
but does not seem to affect anything as far as I can tell.
