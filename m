From: "nodupe" <nodupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] (filebot)(refactor)(native libmediainfo fix)
Date: Fri, 30 May 2025 18:41:51 +0000
Message-ID: <412423.c2923150970@nixpkgs.nixlore.dev>
In-Reply-To: <412423@nixpkgs.nixlore.dev>
References: <412423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412423#issuecomment-2923150970
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test it: run 'filebot -script fn:sysinfo' on the cli.


In case of success output should contain:
FileBot 5.1.7 (r10514)
JNA Native: 7.0.0
MediaInfo: 25.04

In case of failure output will throw libmediainfo errors:
FileBot 5.1.7 (r10514)
JNA Native: 7.0.0
MediaInfo: java.lang.UnsatisfiedLinkError: Unable to load library 'mediainfo':
/nix/store/y2f56kbnc0gznl2g1kq2sbair731x6yj-curl-8.13.0/lib/libcurl-gnutls.so.4: version `CURL_GNUTLS_3' not found (required by /nix/store/0yp7i7xhphlzv4v22gd5fspg7a989k08-filebot-5.1.7/opt/lib/Linux-x86_64/libmediainfo.so)
/nix/store/y2f56kbnc0gznl2g1kq2sbair731x6yj-curl-8.13.0/lib/libcurl-gnutls.so.4: version `CURL_GNUTLS_3' not found (required by /nix/store/0yp7i7xhphlzv4v22gd5fspg7a989k08-filebot-5.1.7/opt/lib/Linux-x86_64/libmediainfo.so)
Native library (linux-x86-64/libmediainfo.so) not found in resource path (/nix/store/0yp7i7xhphlzv4v22gd5fspg7a989k08-filebot-5.1.7/opt/jar/filebot.jar)

Since a few months the bumped versions of filebot in nixpkgs throw those errors.
