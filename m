From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openssh:_9.7p1_->_9.8p1_(fixes_CVE-2024-6387_?= =?utf-8?q?=E2=80=9CregreSSHion=E2=80=9D_RCE)?=
Date: Mon, 01 Jul 2024 10:15:13 +0000
Message-ID: <323753.c2199762128@nixpkgs.nixlore.dev>
In-Reply-To: <323753@nixpkgs.nixlore.dev>
References: <323753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323753#issuecomment-2199762128
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the Qualys advisory:

> Finally, if sshd cannot be updated or recompiled, this signal handler
> race condition can be fixed by simply setting LoginGraceTime to 0 in the
> configuration file. This makes sshd vulnerable to a denial of service
> (the exhaustion of all MaxStartups connections), but it makes it safe
> from the remote code execution presented in this advisory.

You may want to consider setting `services.openssh.settings.LoginGraceTime = 0;` in your NixOS configuration while waiting for the channels.
