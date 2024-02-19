From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slskd wants to generate acme certs despite nginx being disabled
Date: Mon, 19 Feb 2024 14:56:36 +0000
Message-ID: <289964.c1952622910@nixpkgs.nixlore.dev>
In-Reply-To: <289964@nixpkgs.nixlore.dev>
References: <289964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289964#issuecomment-1952622910
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The behavior of the module will be changed (and will fix your problem) in #281075.
Meanwhile, can you try disabling `nginx` with `services.nginx.enable = lib.mkForce false;`?
Currently there is an issue in the module, which always enables nginx. So you must override its behavior with `lib.mkForce`.
