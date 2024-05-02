From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/devpi-server: init
Date: Thu, 02 May 2024 06:12:05 +0000
Message-ID: <305286.r2034901319@nixpkgs.nixlore.dev>
In-Reply-To: <305286@nixpkgs.nixlore.dev>
References: <305286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305286#pullrequestreview-2034901319
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Mostly looks great, however:

I can't actually make the `secretFile` option work. It appears devpi has opinions:tm: on the mode of the file -- it must be 0600, and the `LoadCredential` creates the file with group access too.

I think we will have to copy it to a runtime directory or something and ensure the mode is correct, and perhaps set the `secretFile` in the nixos test as well to surface issues here.
