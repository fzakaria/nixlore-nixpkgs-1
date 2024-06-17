From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openpgp-ca: init at 0.13.1
Date: Mon, 17 Jun 2024 14:02:15 +0000
Message-ID: <320522.c2173482058@nixpkgs.nixlore.dev>
In-Reply-To: <320522@nixpkgs.nixlore.dev>
References: <320522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320522#issuecomment-2173482058
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of tests currently fail with the following message:

```
stdout ----
Error: SKIP: Failed to to start gpg-agent. Is the GnuPG agent installed?
Caused by:
    gpgconf: gpgconf: socketdir is '/build/.tmpsygC16'
    gpgconf:    no /run/user dir
    gpgconf:    using homedir as fallback
    gpgconf: error creating socket directory
    gpgconf: fatal error (exit status 1)
```

I'll try debugging this soon, as I'd prefer to not disable the tests

Update: Seems like this isn't really easily fixable.
The tests rely on gnupg being able to write in `/run/user/[...]/` and gnupg does intentionally not respect `XDG_RUNTIME_DIR`, so it's best to just skip those tests.
