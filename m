From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: preliminarySelfsigned is not working with postRun script
Date: Thu, 15 Aug 2024 12:09:00 +0000
Message-ID: <334817.c2291154165@nixpkgs.nixlore.dev>
In-Reply-To: <334817@nixpkgs.nixlore.dev>
References: <334817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334817#issuecomment-2291154165
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The self-signed service is only run when no certificate file exists (`ConditionPathExists`). Adding the `postRun` script as `ExecStartPost` to it, would then only run the script once if not certificate exists.

Ah yes that's true, I was replying on mobile and didn't have a chance to check selfsigned to make sure that was an option for certain.
 
> The example in the postRun options shows how to use it to copy files. I could not find that this is not recommended (Option description or NixOS Manual).

Again you're right. It just so happens that the last few issues opened wrt permissions/cert files this was the answer I gave (e.g. #331805).

> I agree that this is better. I was not sure how to deal with the permissions. But after looking into the source how nginx configures acme and reading the NixOS manual, I figured it out.
> 
> I find the NixOS manual chapter about acme lacking for configuring generic services. It only explains how to do it with nginx. But the nginx module has built in support by configuring additional settings on the certificate and the systemd service. And nginx is special, because it is itself required to use http validation.
> 
> Could you add a description, on how to set this up yourself? Mention the group option to get read permissions on the files. And especially how you should configure the systemd service. What unit to require (the `acme-finished-$cert.target`?) and what unit for the after option (the same?).

Agreed, and because you're not the first to end up in a situation like this, I'll try to get it done soonish. For my own sake/context, what other service were you trying to add the certs to? In my own systems the only good example I have is [hashicorp Vault](https://github.com/m1cr0man/nix-configs/blob/4b9e574bf06f9ddadf8ee3eb292c8ec1640dc355/modules/servers/vault.nix#L3).

For a quick answer, generally there's 3 options: Add your service's user to the acme group; Set the cert's group to the user's group; Create a new group which is used for the certs and add both the acme user + your service's user to it. I generally do the first option because I'm not too paranoid about one service stealing another's certs, and I also use wildcard certs. Wrt dependencies, I generally add only an `After=` clause on `acme-finished-$cert.target`, as this allows the service to start even if renewal fails.
