From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Mon, 20 Jan 2025 11:25:42 +0000
Message-ID: <350065.c2602165290@nixpkgs.nixlore.dev>
In-Reply-To: <350065@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#issuecomment-2602165290
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the test fail, which I have no clue why it exists, nor how to fix it

### Explanation of how can you debug it

This could be useful to run commands in the VM without having to rebuild it every time: https://wiki.nixos.org/wiki/NixOS_VM_tests#Connecting_to_an_interactive_VM_via_SSH
After copying the ssh config from that wiki into `nodes.machines` in the shoko nixos test, for some reason I can't connect to it when the machine is ran by `nixbld` (this happens when you do `nix-build -A nixosTests.shoko` or the same with `nix build ...`). To fix that I can build the VM, and run it as my user with `$($(nix-build -A nixosTests.shoko.driver)/bin/nixos-test-driver)`. Then I can get a shell inside the VM with `ssh root@localhost -p 2000`.

Inside the VM, the shoko service throws `Access to the path '/var/lib/shoko/settings-server.json' is denied.`. This file doesn't exists, there are only webui files:

```console
[root@machine:~]# find -L /var/lib/shoko
/var/lib/shoko
/var/lib/shoko/webui
/var/lib/shoko/webui/favicon.ico
/var/lib/shoko/webui/version.json
/var/lib/shoko/webui/assets
/var/lib/shoko/webui/assets/sora-latin-100-normal-wz_LKC25.woff2
/var/lib/shoko/webui/assets/sora-latin-400-normal-DZtuNFrm.woff2
/var/lib/shoko/webui/assets/sora-latin-200-normal-CSO-6fll.woff2
/var/lib/shoko/webui/assets/sora-latin-500-normal-D6ntt6OU.woff2
/var/lib/shoko/webui/assets/sora-latin-300-normal-sH7t8am-.woff2
/var/lib/shoko/webui/assets/sora-latin-600-normal-C1m6bnBo.woff2
/var/lib/shoko/webui/assets/sora-latin-700-normal-CcRYJWjj.woff2
/var/lib/shoko/webui/assets/sora-latin-800-normal-B4rKiZhk.woff2
/var/lib/shoko/webui/assets/OnePiece-CCVDVjBa.png
/var/lib/shoko/webui/assets/sora-latin-100-normal-Db8iwt7l.woff
/var/lib/shoko/webui/assets/sora-latin-200-normal-E31gOQMh.woff
/var/lib/shoko/webui/assets/sora-latin-500-normal-CmPS9DAJ.woff
/var/lib/shoko/webui/assets/sora-latin-600-normal-DC-VVm69.woff
/var/lib/shoko/webui/assets/sora-latin-700-normal-7BwG48_h.woff
/var/lib/shoko/webui/assets/sora-latin-800-normal-PDlJt_sS.woff
/var/lib/shoko/webui/assets/sora-latin-400-normal-woMVPSgH.woff
/var/lib/shoko/webui/assets/monaco-editor-CWFJhXPe.css
/var/lib/shoko/webui/assets/index-CjvHA5ht.css
/var/lib/shoko/webui/assets/sora-latin-300-normal-_gcayfTt.woff
/var/lib/shoko/webui/assets/shoko_mascot-BxR7aIJM.png
/var/lib/shoko/webui/assets/@monaco-editor
/var/lib/shoko/webui/assets/@monaco-editor/react-CmuKTs2V.js
/var/lib/shoko/webui/assets/@monaco-editor/react-CmuKTs2V.js.map
/var/lib/shoko/webui/assets/common-0jV1spn5.js
/var/lib/shoko/webui/assets/monaco-editor-gpLA3-Rd.js
/var/lib/shoko/webui/assets/vendor-DsPoBL21.js
/var/lib/shoko/webui/assets/index-s1tCB-Bw.js
/var/lib/shoko/webui/assets/RenamerEditor-BgClqkFS.js
/var/lib/shoko/webui/assets/javascript-BrYQgcVz.js
/var/lib/shoko/webui/assets/lua-nf6ki56Z.js
/var/lib/shoko/webui/assets/typescript-Bu_7SVrm.js
/var/lib/shoko/webui/assets/yaml-CqiVQN8T.js
/var/lib/shoko/webui/assets/typescript-Bu_7SVrm.js.map
/var/lib/shoko/webui/assets/yaml-CqiVQN8T.js.map
/var/lib/shoko/webui/assets/lua-nf6ki56Z.js.map
/var/lib/shoko/webui/assets/RenamerEditor-BgClqkFS.js.map
/var/lib/shoko/webui/assets/javascript-BrYQgcVz.js.map
/var/lib/shoko/webui/assets/common-0jV1spn5.js.map
/var/lib/shoko/webui/assets/index-s1tCB-Bw.js.map
/var/lib/shoko/webui/assets/vendor-DsPoBL21.js.map
/var/lib/shoko/webui/assets/monaco-editor-gpLA3-Rd.js.map
/var/lib/shoko/webui/assets/editor.worker-oRlJJsnX.js.map
/var/lib/shoko/webui/assets/editor.worker-oRlJJsnX.js
/var/lib/shoko/webui/index.html
```

Since the file doesn't exist and dotnet throws an access denied error, most likely the parent directory has permission issues:

```console
[root@machine:/]# stat /var/lib/shoko/
  File: /var/lib/shoko/
  Size: 4096      	Blocks: 8          IO Block: 4096   directory
Device: 253,0	Inode: 168         Links: 2
Access: (0700/drwx------)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2025-01-20 11:03:11.662780450 +0000
Modify: 2025-01-20 11:01:03.098375196 +0000
Change: 2025-01-20 11:01:03.098375196 +0000
 Birth: 2025-01-20 11:01:03.085373543 +0000
```

### Conclusion/TLDR

`/var/lib/shoko` is only accessible by root, when the service is running with the shoko user and group correctly. To fix this, you can set the user and group for the directory:
```diff
diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
index de000171f828..ebc7ed82e19d 100644
--- a/nixos/modules/services/misc/shoko.nix
+++ b/nixos/modules/services/misc/shoko.nix
@@ -70,7 +70,7 @@ in
     #    imperative plugins as well), then symlink the specified plugins.
     system.activationScripts.shoko =
       ''
-        install -dm700 '${cfg.dataDir}'
+        install -dm700 -o shoko -g shoko '${cfg.dataDir}'
       ''
       + optionalString (cfg.webui != null) ''
         rm -rf '${cfg.dataDir}/webui'

```
