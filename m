From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Tue, 30 Apr 2024 08:18:44 +0000
Message-ID: <307731.c2084681203@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2084681203
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there is an alias `dbus.service` in place, to theoretically prevent the exact symptoms here from happening, delaying the dbus implementation switch until the next reboot. Unfortunately our switching script didn't account for this and still restarted it...

This is all stuff that might have ended up being surfaced if this feature would have gotten some more review :shrug: 

In subsequent PRs we can ensure the switching experience gets less disruptive, to be ready when we change the default again, but IMHO a slight bit of pain for unstable users to do this revert now is better than shipping a not-so-much-reviewed feature to the upcoming short release.
