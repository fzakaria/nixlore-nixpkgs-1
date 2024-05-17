From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyperscan: replace with `vectorscan`
Date: Fri, 17 May 2024 21:01:26 +0000
Message-ID: <310772.c2118378517@nixpkgs.nixlore.dev>
In-Reply-To: <310772@nixpkgs.nixlore.dev>
References: <310772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310772#issuecomment-2118378517
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant fedora issue: https://bugzilla.redhat.com/show_bug.cgi?id=2263601

Debian has packages for hyperscan (since at least debian 10) and vectorscan (since debian 12), but they currently only have packages depending on hyperscan and nothing depending on vectorscan.

Reverse dependencies for libhyperscan5 and libvectorscan5 in debian:sid
```
% docker run --rm -it debian:sid
root@d27655d895c4:/# apt update
Get:1 http://deb.debian.org/debian sid InRelease [198 kB]
Get:2 http://deb.debian.org/debian sid/main amd64 Packages [9876 kB]
Fetched 10.1 MB in 2s (6224 kB/s)   
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
43 packages can be upgraded. Run 'apt list --upgradable' to see them.
root@d27655d895c4:/# apt-cache rdepends libvectorscan5
libvectorscan5
Reverse Depends:
  libvectorscan-dev
root@d27655d895c4:/# apt-cache rdepends libhyperscan5
libhyperscan5
Reverse Depends:
  libhyperscan-dev
  libvectorscan5
    libvectorscan5
  libvectorscan5
  suricata
  rspamd
  kbtin
root@d27655d895c4:/#
```
