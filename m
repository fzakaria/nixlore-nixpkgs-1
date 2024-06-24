From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: expose services.xserver.displayManager.importedVariables
Date: Mon, 24 Jun 2024 21:40:39 +0000
Message-ID: <322000.c2187456707@nixpkgs.nixlore.dev>
In-Reply-To: <322000@nixpkgs.nixlore.dev>
References: <322000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322000#issuecomment-2187456707
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not convinced the [PR that introduced this option](https://github.com/NixOS/nixpkgs/pull/93764) was desirable in the first place. If a service needs certain environment variable, it should be passed to it explicitly.

Most services probably do not need `XDG_SESSION_ID`. I just checked Fedora (created user service that runs `env` and set `XDG_SESSION_ID` in `/etc/profile.d`) and it does not pass that to services either.

Also, we already have extremely bloated user service environment compared to Fedora – ¿perhaps from `pam_env` being used for `environment.sessionVariables`?
