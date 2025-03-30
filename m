From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: set rundir deterministically for reproducible builds
Date: Sun, 30 Mar 2025 13:09:22 +0000
Message-ID: <394335.c2764556918@nixpkgs.nixlore.dev>
In-Reply-To: <394335@nixpkgs.nixlore.dev>
References: <394335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394335#issuecomment-2764556918
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Idea: change the patch to set /run or /var/run based on nixpkgs stdenv.*Platform values (or something) instead of letting the upstream build system decide?

That makes sense! Instead of letting `SConscript` check `/run` dynamically, I can pass `rundir` from Nix based on `stdenv.hostPlatform`
```sh
"rundir=${if stdenv.hostPlatform.isLinux then "/run" else "/var/run"}"
```
Then, I’d patch `SConscript` to use this value instead of `os.path.exists("/run")`.

Would this be the right approach? Let me know what you think!
