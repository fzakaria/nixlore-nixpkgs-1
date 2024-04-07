From: "ryota-ka" <ryota-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: make `/tmp`
Date: Sun, 07 Apr 2024 17:57:37 +0000
Message-ID: <301755.c2041545495@nixpkgs.nixlore.dev>
In-Reply-To: <301755@nixpkgs.nixlore.dev>
References: <301755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301755#issuecomment-2041545495
X-GitHub-Login: ryota-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Unlike the files like `/etc/{group,passwd}` that is created with `shadowSetup`, the existence of `/tmp` is considered essential in POSIX/Linux systems.
Here are some facts:

- The `/tmp` directory *shall exist* on POSIX-conforming systems, according to IEEE Std 1003.1-2017[^1]
- Linux Foundation stipulates that *the `/tmp` directory must be made available for programs that require temporary files.* in File System Hierarchy 3.0[^2]

So in my opinion it isn't one of such feature requests but a bug fix.

Here, two questions seem to be clarified:

- a) Should `pkgs.dockerTools` continue to ship POSIX-incompatible Docker images lacking the `/tmp` directory?
- b) If it is undesirable that all the image have the `/tmp` directory in the perspective of security, should #260063 be also reverted?

[^1]: https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap10.html#tag_10_01
[^2]: https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch03s18.html
