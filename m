From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo module changes openssh settings even when using built in ssh server
Date: Thu, 08 Jan 2026 01:33:08 +0000
Message-ID: <306205.c3721525469@nixpkgs.nixlore.dev>
In-Reply-To: <306205@nixpkgs.nixlore.dev>
References: <306205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306205#issuecomment-3721525469
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liveifsh you are experiencing a related but different issue. We did not re-implement every detail of Forgejo's settings state machine in nix.

You should be able to work around your issue by setting both `services.forgejo.settings.server.START_SSH_SERVER = true;` _and_ `services.forgejo.settings.server.DISABLE_SSH = true;`.
