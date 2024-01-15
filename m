From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: fix missing libraries at startup
Date: Mon, 15 Jan 2024 15:35:02 +0000
Message-ID: <265545.c1892392619@nixpkgs.nixlore.dev>
In-Reply-To: <265545@nixpkgs.nixlore.dev>
References: <265545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265545#issuecomment-1892392619
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One little comment I have, though that can be fixed in a different PR, is that the `bin/` directoriy has many binaries wrappped twice:

```
(ins)[nix-shell:~/.cache/nixpkgs-review/pr-265545]$ ls -la results/avidemux/bin/
total 5916
dr-xr-xr-x 1 root root     624 Jan  1  1970 .
dr-xr-xr-x 1 root root      46 Jan  1  1970 ..
-r-xr-xr-x 1 root root   15920 Jan  1  1970 avidemux
-r-xr-xr-x 1 root root   15920 Jan  1  1970 avidemux3_cli
-r-xr-xr-x 1 root root   15920 Jan  1  1970 .avidemux3_cli-wrapped
-r-xr-xr-x 1 root root   15960 Jan  1  1970 .avidemux3_cli-wrapped_
-r-xr-xr-x 1 root root 2329840 Jan  1  1970 ..avidemux3_cli-wrapped-wrapped
-r-xr-xr-x 1 root root   15920 Jan  1  1970 avidemux3_jobs_qt5
-r-xr-xr-x 1 root root   15920 Jan  1  1970 .avidemux3_jobs_qt5-wrapped
-r-xr-xr-x 1 root root   15960 Jan  1  1970 .avidemux3_jobs_qt5-wrapped_
-r-xr-xr-x 1 root root  139448 Jan  1  1970 ..avidemux3_jobs_qt5-wrapped-wrapped
-r-xr-xr-x 1 root root   15920 Jan  1  1970 avidemux3_qt5
-r-xr-xr-x 1 root root   15920 Jan  1  1970 .avidemux3_qt5-wrapped
-r-xr-xr-x 1 root root   15960 Jan  1  1970 .avidemux3_qt5-wrapped_
-r-xr-xr-x 1 root root 3415728 Jan  1  1970 ..avidemux3_qt5-wrapped-wrapped
```
