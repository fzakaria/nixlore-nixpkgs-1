From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-desktop-2024-6.4
Date: Tue, 09 Jul 2024 13:15:43 +0000
Message-ID: <325742.c2217717491@nixpkgs.nixlore.dev>
In-Reply-To: <325742@nixpkgs.nixlore.dev>
References: <325742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325742#issuecomment-2217717491
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, sorry, I forgot to pull latest nixpkgs, now it works. 

Happy to throw together a quick PR.

Do you know _why_ this works? I'm guessing it's got something to do with the checkPhase invoking `dbus-run-session` and passing `cargoCheckHook` into another bash invocation (and cargoCheckHook depends on _logHook).

I got curious, and there aren't any other packages that export _logHook like this: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+_logHook&type=code
