From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sun, 17 Aug 2025 12:16:45 +0000
Message-ID: <369574.c3194348610@nixpkgs.nixlore.dev>
In-Reply-To: <369574@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#issuecomment-3194348610
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
❯ getcap /nix/store/knnqxpy6rbakrhhdbg496fv1hpzjhhy3-gpu-screen-recorder-ui-1.6.1/bin/gsr-global-hotkeys
empty

❯ getcap /nix/store/knnqxpy6rbakrhhdbg496fv1hpzjhhy3-gpu-screen-recorder-ui-1.6.1/bin/gsr-ui
empty

❯ pidof gsr-ui
2883

❯  cat /proc/2883/status | grep CapEff
CapEff:	0000000000000000

❯  pidof gpu-screen-recorder
42594

❯  cat /proc/42594/status | grep CapEff
CapEff:	0000000000800000
```
Yea, GPU-screen-recorder have `cap_sys_nice`.
