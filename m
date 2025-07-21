From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.11.9 -> 0.13.2
Date: Mon, 21 Jul 2025 21:59:13 +0000
Message-ID: <423662.c3099418819@nixpkgs.nixlore.dev>
In-Reply-To: <423662@nixpkgs.nixlore.dev>
References: <423662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423662#issuecomment-3099418819
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I have no idea how to fix this. Could anybody fix this?

Spent some time on it and couldn't get it to work either... I was able to fix the permission issue on the binary, but even then I got errors like:
```
       > thread 'tv_ctrl_c' panicked at tests/common/mod.rs:172:17:
       > Child process exited prematurely with output:
       > fatal runtime error: assertion failed: output.write(&bytes).is_ok()
```

Their new test refactor isn't really nix-friendly.
Maybe @getchoo can give it a try? If not, we might have to disable the checkPhase for now, and possibly open an new issue upstream.
