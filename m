From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: preliminarySelfsigned is not working with postRun script
Date: Thu, 15 Aug 2024 10:16:24 +0000
Message-ID: <334817.c2291023610@nixpkgs.nixlore.dev>
In-Reply-To: <334817@nixpkgs.nixlore.dev>
References: <334817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334817#issuecomment-2291023610
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The selfsigned certs will be in /var/lib/acme before postRun is executed, however the postRun is part of acme-$cert.service and if renewal fails then postRun will be cancelled. This is expected behaviour.

If you want to copy the selfsigned certs to another location regardless of renewal result, you could either add an ExecStartPost to acme-selfsigned-$cert.service or have a separate unit configured to start after it.

This also highlights why we recommend not copying the certs out of var/lib/acme in situations like this. Is it possible to configure the service that needs your certs to read from the standard location (config.security.acme.$cert.directory) ? That would circumvent the issue entirely.
