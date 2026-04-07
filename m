From: "lemoer" <lemoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: TexText fail to detect GUI library
Date: Tue, 07 Apr 2026 23:58:38 +0000
Message-ID: <384042.c4202894988@nixpkgs.nixlore.dev>
In-Reply-To: <384042@nixpkgs.nixlore.dev>
References: <384042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384042#issuecomment-4202894988
X-GitHub-Login: lemoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, I created a patch for requirements_check.py, which should be able to fix it:

```patch
--- /nix/store/1mbpgf0a2clsi79x4vjz708m76jvrnvf-inkscape-with-extensions-1.4.2/share/inkscape/extensions/textext/requirements_check.py	1970-01-01 01:00:01.000000000 +0100
+++ ./requirements_check.py	2026-04-08 01:51:52.972091942 +0200
@@ -108,7 +108,9 @@

     @staticmethod
     def call_command(command, return_code=0):
-        p = subprocess.Popen(command, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
+        env = os.environ.copy()
+        env["PYTHONPATH"] = ":".join(sys.path)
+        p = subprocess.Popen(command, stdout=subprocess.PIPE, stderr=subprocess.PIPE, env=env)
         stdout, stderr = p.communicate()
         if return_code is not None and p.returncode != return_code:
             raise subprocess.CalledProcessError(p.returncode,command)
```

I am not 100% sure, if it will work within inkscape then, but I was able to execute `./.__main__.py-wrapped` without error, after copying this from my nix store to a tmp directory and applying this patch.

However, I did not figure out yet how to apply this patch, such that it is contained within the nix store.
