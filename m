From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix help links mangled
Date: Tue, 12 Nov 2024 23:47:45 +0000
Message-ID: <355548.c2471873798@nixpkgs.nixlore.dev>
In-Reply-To: <355548@nixpkgs.nixlore.dev>
References: <355548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355548#issuecomment-2471873798
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `@docroot@` looks weird but it's just because Nix doesn't pre-process its markdown files before displaying them, as it isn't expecting to show links anyway. The issue exists for all links, not just `@docroot@`:

```text
$ nix help | grep "show help"
      · 8;;./nix3-help.mdnix help8;; - show help about nix or a particular subcommand 
      · 8;;./nix3-help-stores.mdnix help-stores8;; - show help about store types and their settings 
```
