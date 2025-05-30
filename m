From: "crasm" <crasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: umask from `/etc/login.defs` is not applied
Date: Fri, 30 May 2025 06:41:22 +0000
Message-ID: <346922.c2921382557@nixpkgs.nixlore.dev>
In-Reply-To: <346922@nixpkgs.nixlore.dev>
References: <346922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346922#issuecomment-2921382557
X-GitHub-Login: crasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering it's been the de-facto default, I think the default value of `security.loginDefs.settings.UMASK` should be changed to 022. Then as long as `pam_umask.so` is added to `/etc/pam.d/login`, any explicit setting would be honored (if I'm not mistaken). I can see a umask of 077 being set in the hardened profile, for example.
