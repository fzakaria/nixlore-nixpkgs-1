From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mangohud: Failed to initialize PMU! (Permission denied)
Date: Sat, 04 May 2024 14:10:42 +0000
Message-ID: <309034.c2094215552@nixpkgs.nixlore.dev>
In-Reply-To: <309034@nixpkgs.nixlore.dev>
References: <309034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309034#issuecomment-2094215552
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Pandapip1! It looks like there's an upstream issue tracking this: https://github.com/flightlessmango/MangoHud/issues/1082. 

I'll look into this more to see how we can get this working, but I don't think this is something we can solve directly in the mangohud package. We'll need to use a separate NixOS module for `intel_gpu_top` since it'll require a security wrapper to enable `CAP_PERFMON`.

After creating a intel-gpu-tools module that sets the capabilities, I'm pretty sure we'll be able to get it working through something like this:
```nix
hardware.intel-gpu-tools.enable = true;
```

but this would need to be used in addition to installing mangohud. Installing mangohud by itself wouldn't be enough.
