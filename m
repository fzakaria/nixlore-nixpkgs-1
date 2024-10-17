From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Thu, 17 Oct 2024 19:00:06 +0000
Message-ID: <342082.c2420315362@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2420315362
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected `lvm2` down to this range:
```
# possible first bad commit: [569dd5d089ae4ecf457c80fa75b2e2f6face2ff4] configure: autoreconf
# possible first bad commit: [3b9bb773fe5e1023003c8ff10505b6f1ba3e82c6] configure.ac: 3.7.0 is new minimal sanlock versioh
# possible first bad commit: [716fc27fdd6b03ed1dc7ce4aa25e537e0a044bcf] dmeventd: use daemon_close_stray_fds
# possible first bad commit: [79cdfc8ca650dec3ec6ea5e6eafbca2e3a2ebc9e] libdaemon: implement daemon_close_stray_fds
# possible first bad commit: [ecb83990050247782d2ebea4f7e588eac8e0a14f] lvm: use configure proc dir in lvm.conf
# possible first bad commit: [84b084c9b6925a527852f7c2a00ac3f3edacc95d] configure.ac: define DEFAULT_PROC_DIR in one place
```
Can't bisect any further due to build issues in that range, but https://github.com/lvmteam/lvm2/commit/79cdfc8ca650dec3ec6ea5e6eafbca2e3a2ebc9e looks suspicious as it changes how closing stray fds works in the command line tools.

This seems like an upstream bug to me, as we already set `LVM_SUPPRESS_FD_WARNINGS` in stage 1 init: https://github.com/NixOS/nixpkgs/blob/d8cbc263bcbba09a99814a52420e204b549fd216/nixos/modules/system/boot/stage-1-init.sh#L29

**Edit**: confirmed it's the commit I linked above and still happens on the latest version of LVM2. I've opened https://gitlab.com/lvmteam/lvm2/-/issues/20 upstream.
