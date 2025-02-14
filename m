From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire: many rtkit warnings
Date: Fri, 14 Feb 2025 17:15:25 +0000
Message-ID: <382076.c2659867446@nixpkgs.nixlore.dev>
In-Reply-To: <382076@nixpkgs.nixlore.dev>
References: <382076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382076#issuecomment-2659867446
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Log noise makes debugging other issues harder. I found this while digging through journalctl output for information related to a different issue and the yellow warning text stood out. The other issue is an interaction between systems so I can't look at the logs of just one or two units.

Looking at the pipewire module-rt code, it will prefer to directly set RT and nice if that's allowed and then will not check for RTKit at all, so I don't think that disabling it would have any user-visible impact except for reducing log noise. Unfortunately their check for whether they can use rtkit only checks for the presence of dbus, not the presence of an RTKit provider on that bus.
