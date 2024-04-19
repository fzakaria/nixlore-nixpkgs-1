From: "meutraa" <meutraa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Fri, 19 Apr 2024 08:55:08 +0000
Message-ID: <279789.c2066131744@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2066131744
X-GitHub-Login: meutraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have issues with the latest version of the display-edid-apply script (using applyAtRuntime, as the kernel parameters is still broken).

With applyWithKernelParameters false, the only log line displayed is:

```
log "loading kernel parameters from /proc/cmdline"
```

In this case the edid is not applied.

---

With applyWithKernelParameters true it ends with:

```
log "EDID is already up to date with '%s'" "${edidPath}"
```

I checked the hash of the current-firmware edid.bin and it did indeed match that of the edid_override. So CHANGED remains 0, and the trigger hotplug doesn't occur. With a manual trigger hotplug, the edid is functioning. I'm really not sure what is going on here. Perhaps something odd with the kernel where it loads it, but doesn't really.
