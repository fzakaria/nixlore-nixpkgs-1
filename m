From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security.acme: support encrypted credentials
Date: Tue, 01 Jul 2025 12:28:02 +0000
Message-ID: <382053.c3023808791@nixpkgs.nixlore.dev>
In-Reply-To: <382053@nixpkgs.nixlore.dev>
References: <382053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382053#issuecomment-3023808791
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm open to adding a test but I would probably need someone to point me in the right direction.

There's an example using `LoadCredentialEncrypted` at `nixos/tests/systemd-credentials-tpm2.nix`.

The interesting part is `virtualisation.tpm.enable = true`. After this, you can use `systemd-creds --with-key=host+tpm2 encrypt --name=testkey` to encrypt credentials, and the probably use the spectialization functionality to then switch to a config using `security.acme` and the credentials encrypted before.
