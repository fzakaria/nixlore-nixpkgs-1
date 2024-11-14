From: "Snektron" <Snektron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.nsight_systems: fix autoPatchelf errors (and more)
Date: Thu, 14 Nov 2024 12:06:46 +0000
Message-ID: <355470.c2476181650@nixpkgs.nixlore.dev>
In-Reply-To: <355470@nixpkgs.nixlore.dev>
References: <355470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355470#issuecomment-2476181650
X-GitHub-Login: Snektron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems there is still something missing. I'm getting this error while trying to run nsys-ui:
```
$ QT_QPA_PLATFORM=xcb result-bin/bin/nsys-ui
                                                                                                                                                                   zooi-env 
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

################# ERROR: CrashReporter #################
CrashReporter

Qt initialization failed

Could not find the Qt platform plugin "xcb" in ""
 - Qt plugin search path: /nix/store/bnvaxw6d2dgj1rxva6pq3g4zxkmyf0f0-nsight_systems-2023.4.4.54-bin/nsight-systems/2023.4.4/host-linux-x64
 - Qt plugin search path: /nix/store/bnvaxw6d2dgj1rxva6pq3g4zxkmyf0f0-nsight_systems-2023.4.4.54-bin/nsight-systems/2023.4.4/host-linux-x64
Application is going to abort
sh: line 1: xmessage: command not found
/nix/store/bnvaxw6d2dgj1rxva6pq3g4zxkmyf0f0-nsight_systems-2023.4.4.54-bin/nsight-systems/2023.4.4/host-linux-x64/nsys-ui: line 63: 158135 Aborted                 (core dumped) "$NV_AGORA_PATH/CrashReporter" --hide-stack "NVIDIA Nsight Systems" "NsightSystems" "2023.4.4 (Build 2023.4.4.54-234433681190v0)" "$NV_QUADD_PATH" "$@"
```
