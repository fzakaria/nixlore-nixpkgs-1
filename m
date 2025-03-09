From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertube: 6.3.3 -> 7.0.1
Date: Sun, 09 Mar 2025 21:21:45 +0000
Message-ID: <377362.c2709072502@nixpkgs.nixlore.dev>
In-Reply-To: <377362@nixpkgs.nixlore.dev>
References: <377362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377362#issuecomment-2709072502
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it builds now correctly, but plugins can't compile because it seems to be killed probably by systemd (?)
> 
> ```
> lut 26 02:44:43 nixpetb peertube[4138]: [montreal.tube:443] 2025-02-26 02:44:43.333 error: Cannot register plugins and themes. {                                                  
> lut 26 02:44:43 nixpetb peertube[4138]:   "err": {                                                                                                                                 
> lut 26 02:44:43 nixpetb peertube[4138]:     "err": {                                                                                                                               
> lut 26 02:44:43 nixpetb peertube[4138]:       "stack": "Error: Command failed: yarn install --pure-lockfile\nwarning package.json: No license field\nwarning Skipping preferred cac
> he folder \"/nix/store/x1ifdg1sxyjp6r7ppq52w4wj4pgick31-peertube-7.0.1/.cache/yarn\" because it is not writable.\nwarning Selected the next writable cache folder in the list, will
>  be \"/tmp/.yarn-cache-996\".\nwarning No license field\n\n    at ChildProcess.exithandler (node:child_process:422:12)\n    at ChildProcess.emit (node:events:517:28)\n    at maybe
> Close (node:internal/child_process:1098:16)\n    at ChildProcess._handle.onexit (node:internal/child_process:303:5)",                                                              
> lut 26 02:44:43 nixpetb peertube[4138]:       "message": "Command failed: yarn install --pure-lockfile\nwarning package.json: No license field\nwarning Skipping preferred cache fo
> lder \"/nix/store/x1ifdg1sxyjp6r7ppq52w4wj4pgick31-peertube-7.0.1/.cache/yarn\" because it is not writable.\nwarning Selected the next writable cache folder in the list, will be \
> "/tmp/.yarn-cache-996\".\nwarning No license field\n",
> lut 26 02:44:43 nixpetb peertube[4138]:       "code": null,
> lut 26 02:44:43 nixpetb peertube[4138]:       "killed": false,
> lut 26 02:44:43 nixpetb peertube[4138]:       "signal": "SIGSYS",
> lut 26 02:44:43 nixpetb peertube[4138]:       "cmd": "yarn install --pure-lockfile"
> lut 26 02:44:43 nixpetb peertube[4138]:     },
> lut 26 02:44:43 nixpetb peertube[4138]:     "stdout": "yarn install v1.22.22\n[1/4] Resolving packages...\n[2/4] Fetching packages...\n[3/4] Linking dependencies...\n",
> lut 26 02:44:43 nixpetb peertube[4138]:     "stderr": "warning package.json: No license field\nwarning Skipping preferred cache folder \"/nix/store/x1ifdg1sxyjp6r7ppq52w4wj4pgick3
> 1-peertube-7.0.1/.cache/yarn\" because it is not writable.\nwarning Selected the next writable cache folder in the list, will be \"/tmp/.yarn-cache-996\".\nwarning No license fiel
> d\n"
> lut 26 02:44:43 nixpetb peertube[4138]:   }
> lut 26 02:44:43 nixpetb peertube[4138]: }
> ```

This is happening with the current version in 6.3.3 that pkgs has. So I don't think related to this new version but never the less would be nice to fix.
