From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Thu, 29 May 2025 21:16:48 +0000
Message-ID: <410912.c2920608437@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#issuecomment-2920608437
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> SSL is more complicated, the options got renamed in 2.4 (see https://doc.dovecot.org/2.4.0/installation/upgrade/2.3-to-2.4.html#converted-settings)
> 
> if you want to do something like `mkRenamedOptionModule`, you need to know what to rename the option to and thus you need to evaluate `package.version`, which is - as far as I know - not possible since that creates a circular dependency -> infrec

Importing a module conditionally on a config value is inf-rec.

In some scenarios you may be able to set the option path _supplied to_ `mkRenamedOptionModule` dynamically, since _that_ only gets evaluated _within_ the rename module, but I'd need to test that out to be sure in this scenario. You may also be able to make the warning conditional using `lib.modules.doRename` or `mkRenamedOptionModuleWith`.

In a worst case, you can implement aliases and warnings manually, assuming it proves worth the effort. But I'd defer looking at the details of if/how to do that until the PR is undrafted.
