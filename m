From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: earlyoom: not notifying with enableNotifications
Date: Mon, 20 Jan 2025 20:58:53 +0000
Message-ID: <374959.c2603220984@nixpkgs.nixlore.dev>
In-Reply-To: <374959@nixpkgs.nixlore.dev>
References: <374959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374959#issuecomment-2603220984
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I suspected, simply adding
```nix
{
  systemd.services.earlyoom.serviceConfig.User = "<username>";
}
```
fixes the issue. What's the best way to expose this in the nixos module? There's `users.users` but of course no way of knowing _which_ user to run as for a multi-user setup, and we can't make it a user script, for permission reasons I think (when I tried it stopped killing things at all, but I didn't investigate deeply).

Also, I just realized this is probably an upstream issue: https://github.com/rfjakob/earlyoom/issues/270.
