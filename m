From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer-daemon: 3.9.0 -> 3.10.1
Date: Fri, 28 Mar 2025 18:37:59 +0000
Message-ID: <384992.c2762147169@nixpkgs.nixlore.dev>
In-Reply-To: <384992@nixpkgs.nixlore.dev>
References: <384992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384992#issuecomment-2762147169
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wonder if the current `postPatch` is the best way:
```nix
substituteInPlace run_openrazer_daemon.py \
 --replace-fail "/usr" "$out"
 ```
This replaces all occurrences of `/usr`, including the shebang `(#!/usr/bin/python3)`.
As a result, the Python3 path ends up being something like:

```shell
#!/nix/store/***python3.12-openrazer-daemon-3.10.1/bin/python3
```
Which, I believe, is incorrect since it will try to points `python3` inside the openrazer package. 
I think that a better approach would be:
```nix
      postPatch = ''
        substituteInPlace openrazer_daemon/daemon.py \
          --replace-fail "plugdev" "openrazer"
        patchShebangs run_openrazer_daemon.py
        substituteInPlace run_openrazer_daemon.py \
          --replace-fail "/usr/share" "$out/share"
      '';
```
This way, `patchShebangs` ensures the python path is set to: `#!/nix/store/****python3-3.12.9/bin/python3` instead, while still replacing `/usr/share` with `$out/share` as intended.
