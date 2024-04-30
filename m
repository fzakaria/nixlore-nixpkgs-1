From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Tue, 30 Apr 2024 06:59:42 +0000
Message-ID: <307731.c2084521651@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2084521651
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both dbus and dbus-broker are unstoppable . As in they're services that should not be stopped during the lifetime of a boot. Normally  our switch-to-configuration takes care of not restarting them. But that logic is missed if you swap out the backend. 


Switching into a configuration that switches from one to the other is not supported and can not be supported.   We can not make it work.  There isn't much debugging we can do as it's not a feature that dbus supports.

If you still have problems after rebooting let us now
