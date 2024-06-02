From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Sun, 02 Jun 2024 15:53:03 +0000
Message-ID: <315874.c2143910045@nixpkgs.nixlore.dev>
In-Reply-To: <315874@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#issuecomment-2143910045
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, have you checked other authentication modes such as fingerprint and smartcard?
> 
> I don't think these should cause any problems. Arch seems to run this just fine.

I meant that we do not have those files currently. And adding `security.pam.services.gdm-fingerprint.enableGnomeKeyring = true;` creates the file with only some minimal rules.

I am not confident enough with PAM to be able to predict the effects it will have.

Wanted to look deeper into PAM this weekend but stuff got in the way. Finding someone who understands PAM and/or GDM for review would make this faster.

> Would love to see this patch in 24.05 too since it's also broken there.

Probably would want to run it in unstable for a bit to catch possible issues.
