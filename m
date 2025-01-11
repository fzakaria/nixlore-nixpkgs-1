From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Geary's WebkitGTK bwrap sandboxing crashes
Date: Sat, 11 Jan 2025 20:38:06 +0000
Message-ID: <372459.c2585401070@nixpkgs.nixlore.dev>
In-Reply-To: <372459@nixpkgs.nixlore.dev>
References: <372459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372459#issuecomment-2585401070
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Found the issue. 

For some insane reason, back when I was hacking away in a nix-build env, a `/usr/local` folder was created. bwrap's `--try-bind-ro` does not account for the file existing but having a permission denied, and thus fails in this particular case.

I'm unsure if this is something that we should fix. 

bwrap *does* seem to indicate that this is intended behaviour, as seen in their `--help`:

```
    --ro-bind-try SRC DEST       Equal to --ro-bind but ignores non-existent SRC
```
note the non-existent, but not the other cases.
