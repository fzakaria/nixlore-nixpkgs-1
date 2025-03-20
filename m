From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ryubing: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks on aarch64-darwin
Date: Thu, 20 Mar 2025 05:05:29 +0000
Message-ID: <391360.c2739159275@nixpkgs.nixlore.dev>
In-Reply-To: <391360@nixpkgs.nixlore.dev>
References: <391360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391360#issuecomment-2739159275
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a "feature", Nixpkgs build tools started detecting when the source repo has a symlink to a non existing file. 

You can manually remove the symlinks by using a find snippet, in postPatch. 

```
find /path/to/search -xtype l -delete
```
