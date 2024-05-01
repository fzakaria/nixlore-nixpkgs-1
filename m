From: "samhh" <samhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turbo: 1.11.3 -> 1.13.2
Date: Wed, 01 May 2024 10:23:30 +0000
Message-ID: <301781.c2088259160@nixpkgs.nixlore.dev>
In-Reply-To: <301781@nixpkgs.nixlore.dev>
References: <301781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301781#issuecomment-2088259160
X-GitHub-Login: samhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've copied the approach taken with GNU parallel, splitting Turbo into `turbo` and `turbo-unwrapped`. `turbo` now disables telemetry and the update notifier by default, though each can be overridden.  The telemetry change at least is easy to validate:

```console
$ nix run ".#turbo-unwrapped" -- telemetry status
Status: Enabled
$ nix run ".#turbo" -- telemetry status
Status: Disabled
```

Edit: Ah, CI isn't happy. Is there a package I can look at for a better pattern?
