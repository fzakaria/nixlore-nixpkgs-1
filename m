From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Tue, 24 Jun 2025 09:49:06 +0000
Message-ID: <419493.c2999601645@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-2999601645
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If it fails, fallback to the original `systemct-import-environment` command without specifying any specific variables to import (to import all environment variables).
> 
> In what circumstances would it fail?

In case `services.dbus.enable` is not enabled. I sent a patch upstream switching from `systemctl-import-environment` to `dbus-update-activation-environment` but it was reverted because a user reported that the command failed because dbus wasn't already running (https://github.com/pop-os/cosmic-session/commit/c22dcdfe065f2db63e1b8c5e8a9a4de9f9e6bb34#commitcomment-159707834).
