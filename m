From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librist: 0.2.10 -> 0.2.11
Date: Fri, 13 Dec 2024 21:33:07 +0000
Message-ID: <357091.c2542416735@nixpkgs.nixlore.dev>
In-Reply-To: <357091@nixpkgs.nixlore.dev>
References: <357091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357091#issuecomment-2542416735
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this breaks darwin
https://code.videolan.org/rist/librist/-/blame/master/meson.build#L43
```
if (host_machine.system() == 'darwin')
        r = run_command('brew', '--prefix', check: true)
        brewoutput = r.stdout().strip()
        inc += include_directories(brewoutput + '/include')
endif
```

https://hydra.nixos.org/build/282103425/nixlog/14

something like this will fix
```diff
diff --git a/meson.build b/meson.build
index 05d00b3..b923958 100755
--- a/meson.build
+++ b/meson.build
@@ -39,7 +39,8 @@ deps = []
 platform_files = []
 inc = []
 inc += include_directories('.', 'src', 'include/librist', 'include', 'contrib')
-if (host_machine.system() == 'darwin')
+if (host_machine.system() == 'darwin'
+    and find_program('brew', required : false).found())
 	r = run_command('brew', '--prefix', check: true)
 	brewoutput = r.stdout().strip()
 	inc += include_directories(brewoutput + '/include')
```
