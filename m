From: "Herschenglime" <Herschenglime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gnome.pomodoro_0.24.1_=E2=86=92_0.25.1?=
Date: Tue, 24 Sep 2024 03:50:49 +0000
Message-ID: <314999.c2370065750@nixpkgs.nixlore.dev>
In-Reply-To: <314999@nixpkgs.nixlore.dev>
References: <314999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314999#issuecomment-2370065750
X-GitHub-Login: Herschenglime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've made a few more attempts over the months trying to get it myself but just haven't been successful, likely due to my relative lack of Gnome and Nix development experience. In the time since I made this issue, the current version has bumped up to v0.26.0.

My current progress is as follows:
https://github.com/NixOS/nixpkgs/commit/27ae86adfd9ac1cfb07207cb27469d06429353dd#diff-0e4792ae56ee0b9bb6df3c99913c477173fec69accba91194d57e71e17bbbb1bL30

Currently, this commit still fails to build, as glib-compile-schemas attempts to open the glib-2.0/schemas folder, but it is not found. The full output log can be found here:

https://gist.github.com/Herschenglime/f23cee579d5c3fa6089975ecf1a65f2e

I'm not sure if this is due to the package's own meson.build or if this happens in one of the glib hooks.

I also tried simply removing the patch to see if the nix-specific glib hooks would pick up the schemas and put them in the right place, but unfortunately the extension part cannot be enabled on a package built this way.

On v25.2, I had a different issue, where the glibPreFixupHook would attempt to mv the schemas folder to its nix location, but the operation would fail as there was already a subfolder with the same name that mv refused to overwrite. I tried temporarily disabling or editing the hook to see if that would help, but I didn't know enough nix to make it work.

Should I try disabling the updated meson.post_install() call to compile schemas and just patch in a manual schema compilation? Is there some tool in the nix glib library that I'm missing?

I'm at a loss - sorry to ping @jtojnar, but any advice would be greatly appreciated!
