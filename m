From: "NomAnor" <NomAnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: preliminarySelfsigned is not working with postRun script
Date: Thu, 15 Aug 2024 11:22:49 +0000
Message-ID: <334817.c2291100713@nixpkgs.nixlore.dev>
In-Reply-To: <334817@nixpkgs.nixlore.dev>
References: <334817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334817#issuecomment-2291100713
X-GitHub-Login: NomAnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The self-signed service is only run when no certificate file exists (`ConditionPathExists`). Adding the `postRun` script as `ExecStartPost` to it, would then only run the script once if not certificate exists.

> This also highlights why we recommend not copying the certs out of var/lib/acme in situations like this.

The example in the postRun options shows how to use it to copy files. I could not find that this is not recommended (Option description or NixOS Manual).

> Is it possible to configure the service that needs your certs to read from the standard location (config.security.acme.$cert.directory) ?

I agree that this is better. I was not sure how to deal with the permissions. But after looking into the source how nginx configures acme and reading the NixOS manual, I figured it out.

I find the NixOS manual chapter about acme lacking for configuring generic services. It only explains how to do it with nginx. But the nginx module has built in support by configuring additional settings on the certificate and the systemd service. And nginx is special, because it is itself required to use http validation.

Could you add a description, on how to set this up yourself? Mention the group option to get read permissions on the files. And especially how you should configure the systemd service. What unit to require (the `acme-finished-$cert.target`?) and what unit for the after option (the same?).
