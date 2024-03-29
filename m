From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Fri, 29 Mar 2024 21:56:07 +0000
Message-ID: <300028.c2027772764@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027772764
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`m4/build_to_host.m4` from the tarball at https://github.com/tukaani-project/xz/releases/download/v5.6.1/xz-5.6.1.tar.bz2 (i.e. the one we use) definitely contains the line
```
gl_[$1]_config='sed \"r\n\" $gl_am_configmake | eval $gl_path_map | $gl_[$1]_prefix -d 2>/dev/null'
```
(line 63) which is the same as https://salsa.debian.org/debian/xz-utils/-/blob/debian/unstable/m4/build-to-host.m4?ref_type=heads#L63 and evidence that the tarball linked above is tampered as per the [oss-security post](https://www.openwall.com/lists/oss-security/2024/03/29/4). 

Only the GitHub tarball labeled "Source code" in the [Assets section of the GH release](https://github.com/tukaani-project/xz/releases/tag/v5.6.1) is not affected, because that is auto-generated, but that is irrelevant to Nixpkgs; the other assets are uploaded by the upstream maintainer, as can be seen by the accompanying signature (`.sig`) files.
