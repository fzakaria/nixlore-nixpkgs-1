From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with `security.enableWrappers = false`
Date: Mon, 30 Dec 2024 18:44:41 +0000
Message-ID: <369441.c2565807312@nixpkgs.nixlore.dev>
In-Reply-To: <369441@nixpkgs.nixlore.dev>
References: <369441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369441#issuecomment-2565807312
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, the lack of SUID is not a problem, because `login(1)` is running as root. So the system works correctly if the patch is not applied and PAM tries to execute the unwrapped path (`/nix/store/bxk2n72mwfb6jz9ppywqz2d0f4s3lxha-linux-pam-1.6.1/bin/unix_chkpwd`) instead.

My system does not have sudo or equivalent installed, so it is fine that those wouldn't work.
