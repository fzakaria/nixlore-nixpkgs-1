From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo: Can't use SECRET_URIs
Date: Tue, 24 Oct 2023 12:59:47 +0000
Message-ID: <262802.c1777159444@nixpkgs.nixlore.dev>
In-Reply-To: <262802@nixpkgs.nixlore.dev>
References: <262802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262802#issuecomment-1777159444
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably use the `_URI` versions in our module instead of the current placeholders with `replace-secret`.
`lib.mkDefault`-ing would allow users to easily override it, without `lib.mkForce` and whatnot.
I wasn't aware of those `_URI` settings, thanks for telling me! :) 

Please keep in mind, that your `/var/lib/forgejo` is full of state, and the auto-generated secrets, are within that folder (by default), and even get automatically backed up if you enable `services.forgejo.dump.enable` (though those dumps might be annoying to restore).

 Additionally, this also reminded me that I should really upstream my use of forgejo's `contrib/environment-to-ini` binary into our nixpkgs module.
 It is the one that is used within the official container/docker image, to allow the configuration via environment variables.
 
 I use that in my config to provide secret for things like `service.HCAPTCHA_SECRET` and to redact things like `mailer.HOST`.
 For that, I use a single `EnvironmentFile` passed to `systemd`. But this could also be extended and used with `systemd-creds` instead.
