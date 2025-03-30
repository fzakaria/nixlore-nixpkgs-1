From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Sun, 30 Mar 2025 18:14:52 +0000
Message-ID: <387642.rc2020221561@nixpkgs.nixlore.dev>
In-Reply-To: <387642.rc2020219218@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev> <387642.rc2020219218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#discussion_r2020221561
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -712,7 +699,6 @@ in
>        wantedBy = [ "multi-user.target" ];
>        restartTriggers = [
>          cfg.configFile
> -        modulesDir

Oh right, *that* is the actual functional reason for that having been there instead of being just vibes. I tried to avert it 🤷

Now that you say it, I think this part should be explicitly reverted.
