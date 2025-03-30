From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: set rundir deterministically for reproducible builds
Date: Sun, 30 Mar 2025 16:28:20 +0000
Message-ID: <394335.c2764636061@nixpkgs.nixlore.dev>
In-Reply-To: <394335@nixpkgs.nixlore.dev>
References: <394335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394335#issuecomment-2764636061
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Idea: change the patch to set /run or /var/run based on nixpkgs stdenv.*Platform values (or something) instead of letting the upstream build system decide?
> 
> That makes sense! Instead of letting `SConscript` check `/run` dynamically, I can pass `rundir` from Nix based on `stdenv.hostPlatform`
> 
> ```shell
> "rundir=${if stdenv.hostPlatform.isLinux then "/run" else "/var/run"}"
> ```
> 
> Then, I’d patch `SConscript` to use this value instead of `os.path.exists("/run")`.
> 
> Would this be the right approach? Let me know what you think!

That makes sense! I guess you could only apply the patch when `stdenv.hostPlatform.isLinux`?

I noticed on NixOS it seems `/var/run` is symlinked to `/run`... I wonder if we support any systems where `/var/run` does not exist?
