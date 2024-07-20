From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd.sysusers.enable` breaks `hashedPasswordFile`
Date: Sat, 20 Jul 2024 18:04:17 +0000
Message-ID: <318365.c2241246660@nixpkgs.nixlore.dev>
In-Reply-To: <318365@nixpkgs.nixlore.dev>
References: <318365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318365#issuecomment-2241246660
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say that's a pretty big deal, because it's security relevant - people might unexpectedly end up with an insecure password or lock themselves out of a system - and because of the docs currently imply it works with immutable users:

> The full path to a file that contains the hash of the user’s password. The password file is read on each system activation. [...]  If the option `users.mutableUsers` is `true`, the password defined in one of the three options will only be set when the user is created for the first time. After that, you are free to change the password with the ordinary user management commands. If `users.mutableUsers` is `false`, you cannot change user passwords, they will always be set according to the password options.

~It used to work~, it's dangerous, so it should be ~reverted or~ fixed or at the very least very clearly documented and warned about.

Edit: Sorry, forget that this was about` sysusers`.
