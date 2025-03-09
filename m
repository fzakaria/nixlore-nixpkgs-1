From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.8.1 -> 1.9.1
Date: Sun, 09 Mar 2025 20:40:32 +0000
Message-ID: <388476.c2709057374@nixpkgs.nixlore.dev>
In-Reply-To: <388476@nixpkgs.nixlore.dev>
References: <388476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388476#issuecomment-2709057374
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you'll see by the checks, it seems to be passing. However, it *wasn't* building until I added `checkFlags = [ "RUST_BACKTRACE=1" ]`. Before, it was giving me:
```
       > thread 'tests::echo::echo_dict' panicked at test-output/src/tests/echo.rs:64:6:
       > run setup: DependencyResolutionFailed("Unable to determine package versions: error sending request for url (https://repo.hex.pm/packages/gleam_stdlib)")  
```

I'm undrafting this for now, because it does seem to work, but I don't know *why* that made it work. If anyone could help me figure out why, and if there's a better fix, I'd appreciate it.
