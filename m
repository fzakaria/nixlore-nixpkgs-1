From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Tue, 24 Jun 2025 12:28:04 +0000
Message-ID: <419493.c3000195415@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-3000195415
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Or is that only an issue with systems that don't use systemd, even with dbus-update-activation-environment?
> > 
> > 
> > I don't follow. Do you mind expanding on that?
> 
> Can the issue where dbus-update-activation-environment fails because D-Bus hasn't started yet, that caused your upstream change to be reverted, happen on systems that use systemd, or just ones that don't?

I'm not 100% sure about that one. And diffing the output of `systemctl --user show-environment` when using the dbus command vs systemctl has showed that the result is the same. So maybe its best to use systemctl here because there's already a check for if systemd is present or not 2 lines above that.
