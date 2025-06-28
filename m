From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Sat, 28 Jun 2025 18:49:13 +0000
Message-ID: <419838.c3015981239@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3015981239
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://docs.kernel.org/driver-api/firmware/firmware-usage-guidelines.html, I figured I'd give it a go with my own overlay:

```
linux-firmware = prev.linux-firmware.overrideAttrs (old: rec {
  pname = "linux-firmware";
  version = "20250613";
  src = prev.fetchFromGitLab {
    owner = "kernel-firmware";
    repo = "linux-firmware";
    rev = "12fe085fa4096dedd82a9af0901fb8721379011f";
    hash = "sha256-qygwQNl99oeHiCksaPqxxeH+H7hqRjbqN++Hf9X+gzs=";
  };
});
```

using the older 20250613 firmware with the latest master 6.15.4 kernel.

Interestingly enough, I saw the same sticking refresh behavior with ghostty.  I also realized that whatever is happening with this particular bug, it seems confined to the ghostty window itself.  The clock in my i3bar which shows seconds is still clearly updating.

Then I tried my old fallback, st, without the GPU acceleration of ghostty, and it worked fine.  Firefox works okay for now.  But I haven't had much time to test a lot of video playback or actual gaming to see how stable things are.  There's also already a 20250627 to try out.  Although from my testing here, the ghostty weirdness seems more kernel specific rather than firmware specific.

Anyway, long story short, not smooth sailing entirely at the moment.
