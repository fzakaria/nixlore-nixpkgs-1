From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hspell: Add zlib
Date: Tue, 31 Dec 2024 17:27:58 +0000
Message-ID: <369595.c2566611704@nixpkgs.nixlore.dev>
In-Reply-To: <369595@nixpkgs.nixlore.dev>
References: <369595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369595#issuecomment-2566611704
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Incorporated your fix.

Also confirmed (going back and forth between the version built against this and the one from `nixos-unstable`) that this appears to fix the Geary’s weird freeze (well, I could interact with the UI, but the messages were stuck loading) and the following is no longer output into the console:

```ShellSession
$ geary
Hspell: can't run gzip -dc '/nix/store/rj33i89v9r2kpdhv3783ajf6dk0nxhii-hspell-1.4/share/hspell/hebrew.wgz.prefixes'.
Hspell: can't run gzip -dc '/nix/store/rj33i89v9r2kpdhv3783ajf6dk0nxhii-hspell-1.4/share/hspell/hebrew.wgz.prefixes'.
Could not create GBM EGL display: EGL_NOT_INITIALIZED. Aborting...
*[wrn] 18:29:13.0226 geary:application-client.vala:464: Forcing shutdown of Geary, 7s passed...
$ 
gzip: 
gzip: stdout: Broken pipe
stdout: Broken pipe
```

Looks like the gzip failure was breaking webkitgtk process.
