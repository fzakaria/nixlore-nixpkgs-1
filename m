From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Sat, 19 Apr 2025 22:06:53 +0000
Message-ID: <376176.c2816884078@nixpkgs.nixlore.dev>
In-Reply-To: <376176@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#issuecomment-2816884078
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scandiravian Are you still interested in this?

I rebased, updated to the latest version, applied most of the suggestions above (for grist-core, not friendly_traceback yet) and put in an ugly workaround for NoBrokenSymlinks. It passes the vm test now, and the app starts but says it can't find python when tyring to create a new sheet. Probably the wrapper, but I am running out of time I am willing to invest for now. :/
EDIT: That was a missing sandbox variable while testing. Without gvisor one needs to set GRIST_SANDBOX to `lib.getExe pkgs.grist-core.pythonEnv`

If that sounds interesting to you, please feel free to take from https://github.com/phaer/nixpkgs/tree/init-grist-core. Otherwise please let me know should you not plan to re-visit this :)
