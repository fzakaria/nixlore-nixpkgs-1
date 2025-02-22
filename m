From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Sat, 22 Feb 2025 12:33:22 +0000
Message-ID: <371242.c2676179689@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2676179689
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't you trap the signal and send TERM to PostgreSQL before potentially repeating the ABRT/KILL?

IIUC, the idea of KILL is, that I can **not** trap it.

I'm not exactly sure how nix kills the builder, though. I assume it must be via KILL, because of those observations. Consider this example:

```
nix-build --no-link -E "with import ./. {}; runCommand \"test\" {} \"echo hello; trap 'echo trapped' EXIT; sleep 1000\""
```

This will print hello, then sleep. When you cancel the build, it does **not** show "trapped" for me.

To double check, run it straight in bash:

```
bash -c "echo hello; trap 'echo trapped' EXIT; sleep 1000"
```

This will print "trapped" when killing.

So.. I don't think we can trap this.
