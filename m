From: "ifd3f" <ifd3f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caligula: 0.4.6 -> 0.4.7
Date: Fri, 24 May 2024 22:58:46 +0000
Message-ID: <314316.c2130488193@nixpkgs.nixlore.dev>
In-Reply-To: <314316@nixpkgs.nixlore.dev>
References: <314316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314316#issuecomment-2130488193
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that MacOS (x86_64) works now :)

Should we just merge as-is or mark as non-broken in a separate PR?
```
% export NIXPKGS_ALLOW_BROKEN=1
% nix-build . -A caligula
<snip>
% ls -l ~/Documents/caligula.zip # check size to make sure it's a non-block-aligned file
-rw-r--r--@ 1 astrid  staff  67572487 May 24 15:45 /Users/astrid/Documents/caligula.zip
% result/bin/caligula burn ~/Documents/caligula.zip
Input file: /Users/astrid/Documents/caligula.zip
Detected compression format: no compression
> Is this okay? Yes
> What is the file's hash? skip
> Select target disk disk2 | Lexar USB Flash Drive Media - 8.0 GB (disk, removab
le: yes)
Input: /Users/astrid/Documents/caligula.zip
  Size: 67.6 MB
  Compression: no compression

Output: disk2
  Model: Lexar USB Flash Drive Media
  Size: 8.0 GB
  Block size: 512 B
  Type: disk
  Path: /dev/rdisk2
  Removable: yes

> Is this okay? Yes
> We don't have permissions on /dev/rdisk2. Escalate using sudo? Yes

Password:
```
