From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: avoid restarts and reload whenever possible
Date: Sat, 19 Oct 2024 07:19:41 +0000
Message-ID: <349604.c2423651505@nixpkgs.nixlore.dev>
In-Reply-To: <349604@nixpkgs.nixlore.dev>
References: <349604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349604#issuecomment-2423651505
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might get around though with referencing a static symlink to the actual binary in ExecStart, then the question remains on how to change this symlink after package update. This cannot be done in an ExecStartPre (because unit file changes when store path changes`, but maybe in a separate oneshot service that runs before?

This can be done by referencing /run/current-system which is already being replaced by the activation script
