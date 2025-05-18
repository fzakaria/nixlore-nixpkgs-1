From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgs/phosh,phoc:_0.44.1_=E2=86=92_0.48.0_&_pkgs?= =?utf-8?q?/phrog:_init?=
Date: Sun, 18 May 2025 21:40:41 +0000
Message-ID: <408420.c2889225925@nixpkgs.nixlore.dev>
In-Reply-To: <408420@nixpkgs.nixlore.dev>
References: <408420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408420#issuecomment-2889225925
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this in my config


```
    environment.systemPackages = with pkgs; [
      (pkgs.writeShellScriptBin "frogtest" ''
        exec ${pkgs.phoc}/bin/phoc -S -E '${pkgs.greetd.phrog}/bin/phrog --fake'
      '')
    ];
```

However: 

```
Running compositor on wayland display 'wayland-1'
phoc-output-Message: 23:30:28.086: Output 'WL-1' has invalid physical size, using default scale
phoc-output-Message: 23:30:28.098: Output 'WL-1' added ('(null)'/'(null)'/'(null)'), 0mm x 0mm
phoc-server-Message: 23:30:28.098: Enabling shell mode

(phoc:60831): phoc-idle-inhibit-WARNING **: 23:30:28.101: Failed to get screensaver session proxy: The connection is closed

(phrog:60855): GLib-GIO-ERROR **: 23:30:28.188: Settings schema 'sm.puri.phosh' is not installed

(phoc:60831): phoc-server-WARNING **: 23:30:28.422: Session terminated: Child process killed by signal 5 (0)
```


I really need help
