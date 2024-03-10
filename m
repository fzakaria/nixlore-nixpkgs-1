From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: fix fhsenv etc entries
Date: Sun, 10 Mar 2024 16:57:11 +0000
Message-ID: <286360.c1987293893@nixpkgs.nixlore.dev>
In-Reply-To: <286360@nixpkgs.nixlore.dev>
References: <286360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286360#issuecomment-1987293893
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the summary of the problem statement:

The "insync" package is third-party non-free software written in PySide and shipped as Ubuntu/Debian/Linux Mint/Fedora packages. Its nixpkgs package uses the `build-fhsenv`. Its latest PR is #279426.

Since late last year, the package has started emitting a weird sounding error: "Invalid argument: /etc/mtab." However, due to the package's proprietary nature, it is hard to debug. I have asked this in the official forum, too; it was not clear it would ever be resolved since support may see it as a non-supported Linux issue.

After several rounds of workarounds and investigations, a community member pointed out that it may have been related to the `build-fhsenv` after all. Hence, this PR was introduced. The test also shows that this PR will indeed remove the "insync" package errors.

Again, since "insync" is a 3rd party unfree proprietary software, making further investigation into why and how it needs to read "/etc/mtab" file may be futile and unnecessary. But it suffices to say that /etc/mtab file, by design, should be a symlink that points to `/proc/self/mounts` where `/etc/self ` is a Linux peculiarity that "bwrap bind" would break. That is likely because, "bwrap bind", when dealing with a file, will bind the canonicalize path (similar to `readlink -f`) of the original file to the destination. 

----

I hope this explanation is conclusive, I really would like us move forward and merge this fix. So that people using insync could be unblocked!
