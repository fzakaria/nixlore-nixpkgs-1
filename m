From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Tue, 08 Jul 2025 19:43:08 +0000
Message-ID: <262427.c3050109284@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-3050109284
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you perhaps have sandboxing disabled?

I tested it with `sudo nix build --sandbox ".#homebridge-config-ui-x"` which i believe builds it with `sandbox = true`

The error in the logs above makes it seem like the writeable cache isnt working?  The node-pty-multiarch library usually succeeds by downloading a pre-built binary (hence needing writeable cache), and falls back to trying to compile it if it can't.
