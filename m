From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: magma
Date: Tue, 25 Mar 2025 15:26:44 +0000
Message-ID: <393035.c2751653231@nixpkgs.nixlore.dev>
In-Reply-To: <393035@nixpkgs.nixlore.dev>
References: <393035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393035#issuecomment-2751653231
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea if your builds occur in a tmpfs-backed directory or on disk? I have a fuzzy recollection of the default Nix configuration using a build directory on a tmpfs mount (which is limited to half the amount of RAM)… but I’m on my phone so who knows

Ah yes, good catch - indeed they occur in tmpfs (not by default, but I've configured that myself). So now the 50GB+ RAM usage and "no space left on device" both make sense. My tmpfs was set to 16GB, though.

I will try increasing it to 32GB and building again, will report back.

> Also, did you specify any cudaCapabilities in your Nixpkgs config? If not, I’d recommend doing so because it makes builds faster and closures smaller.

If you mean `cudaSupport`, then yes. ~~Not sure what `cudaCapabilities` are, though - couldn't find that in the manual~~ Found it, set it to `["8.9"]` for my Ada Lovelace card, thanks.

Off topic question if I may: how can I avoid building from source in this case? I do have the following in my `nix.settings`:
```
extra-substituters = ["https://cuda-maintaners.cachix.org"];
extra-trusted-public-keys = ["cuda-maintainers.cachix.org-1:0dq3bujKpuEPMCX6U4WylrUDZ9JyUG0VpVZa7CNfq5E="];
```

Is it just because I'm using unstable and it's not in the cache yet?

In either case, it's always fun to see my CPU at 100% load on all cores, that is a rare sight :D
