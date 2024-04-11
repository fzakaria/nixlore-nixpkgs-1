From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_45_=E2=86=92_46?=
Date: Thu, 11 Apr 2024 14:10:58 +0000
Message-ID: <291339.c2049784712@nixpkgs.nixlore.dev>
In-Reply-To: <291339@nixpkgs.nixlore.dev>
References: <291339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-2049784712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271, I did not realize the GLib typelib already move went through. That means we cannot rely on libgirepository (e.g.  in `pygobject3`) pulling them in and will always need a wrapper:
```ShellSession
$ GI_TYPELIB_PATH= result/bin/powerprofilesctl
Traceback (most recent call last):
  File "/home/jtojnar/Projects/nixpkgs/result/bin/powerprofilesctl", line 8, in <module>
    from gi.repository import Gio, GLib
  File "/nix/store/99klqpc64w7dn5gn50hvxnrhbxcq0byj-python3-3.11.8-env/lib/python3.11/site-packages/gi/importer.py", line 133, in create_module
    raise ImportError('cannot import name %s, '
ImportError: cannot import name Gio, introspection typelib not found
```
I also wonder if `propagatedBuildInputs` for `glib` in `g-i` should not be `depsTargetTargetPropagated` or something.
