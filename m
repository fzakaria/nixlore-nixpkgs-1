From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Mon, 03 Feb 2025 20:26:57 +0000
Message-ID: <302688.c2632002858@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-2632002858
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find this extremely inconsiderate. Now I essentially have the choice:

1. Whenever I log into a system that has Kerberos login, make sure that I'm using an `ssh` binary from the `opensshWithKerberos` package and explicitly write `ssh -o GSSAPIAuthentication=yes`.
2. Make an overlay that replaces `openssh` with `opensshWithKerberos` system-wide and rebuild like a 1000 packages everytime I update.
3. Live with the constant spam of
    ```
    /home/henri/.ssh/config line 9: Unsupported option "gssapiauthentication"
    /home/henri/.ssh/config line 10: Unsupported option "gssapidelegatecredentials"
    ```
   that is coming now from `ssh`, `git`, `mosh`, `rsync`, and all the other tools that use SSH internally.

Also the statement "in an effort to reduce the attack surface" definitely needs citation. Is there *any* other Linux distro out there that compiles OpenSSH without Kerberos support?

Please revert this and backport to stable.
