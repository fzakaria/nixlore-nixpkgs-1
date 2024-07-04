From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Intel VTune
Date: Thu, 04 Jul 2024 02:45:37 +0000
Message-ID: <307132.c2207912914@nixpkgs.nixlore.dev>
In-Reply-To: <307132@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132#issuecomment-2207912914
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gfaster
Thanks, for pointing it out. I've missed it because it works fine for my setup.
Could you please check if the crash is fixed in the updated version?

---

For the reference, I did these steps to reproduce the crash:
1. `killall xsettingsd`
2. `env -i DISPLAY=$DISPLAY HOME=$HOME ./result/bin/vtune-gui`
3. Press `^O` to invoke open file dialog.
4. ```console
   (vtune-gui:828176): GLib-GIO-ERROR **: 02:40:46.745: Settings schema 'org.gtk.Settings.FileChooser' is not installed
   zsh: trace trap (core dumped)  env -i DISPLAY=$DISPLAY HOME=$HOME ./result/bin/vtune-gui
   ```
