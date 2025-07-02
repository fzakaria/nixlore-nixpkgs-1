From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 02 Jul 2025 19:10:33 +0000
Message-ID: <388463.c3029039077@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3029039077
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2xsaiko the following works:

```diff
       # the source file and Dovecot won't try to compile it.
       preStart =
         ''
+          mkdir ${baseDir}/sieve
+          chmod o+w ${baseDir}/sieve
           rm -rf ${stateDir}/sieve ${stateDir}/imapsieve
         ''
         + optionalString (cfg.sieve.scripts != { }) ''
```

the `chmod` is because `/run/dovecot2/sieve` is still owned by `root:root` & `dovecot2` has no write perms... though I am unsure about the security implications of `o+w` (meaning anyone can write sieve scripts to the `bin_path` directory)

maybe `chown` is a better idea? though we'd need to use the user specified in `mail_uid` (2.4) / `cfg.mailUser` (2.3), which is configurable & defaults to null...
