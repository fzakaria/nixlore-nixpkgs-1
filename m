From: "michaelfranzl" <michaelfranzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd NSS module not working (nscd, nsncd, libnss, libc)
Date: Wed, 26 Jun 2024 05:55:21 +0000
Message-ID: <322022.c2190768315@nixpkgs.nixlore.dev>
In-Reply-To: <322022@nixpkgs.nixlore.dev>
References: <322022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322022#issuecomment-2190768315
X-GitHub-Login: michaelfranzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good. It should be also performant because libnss_libvirt just reads local files, there is no network involved.

While reading code, I saw that the entries in `nssDatabases` are actually sorted by `mkOrder` priorities: `mymachines` is 400, and `resolve` is 501; so values for libvirt would lie somewhere in between.
