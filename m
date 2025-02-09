From: "techyporcupine" <techyporcupine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/restic.server: Dependency failed for Restic REST Server.
Date: Sun, 09 Feb 2025 21:19:00 +0000
Message-ID: <380719.c2646605585@nixpkgs.nixlore.dev>
In-Reply-To: <380719@nixpkgs.nixlore.dev>
References: <380719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380719#issuecomment-2646605585
X-GitHub-Login: techyporcupine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Believe I figured out the problem. The listen address is a Tailscale IP, and I think the REST server was starting before Tailscale, so it couldn't bind to the IP and just gave up. I allowed it to listen on any IP now and it works.
