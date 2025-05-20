From: "Golbinex" <Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: reverse_ssh
Date: Tue, 20 May 2025 13:03:14 +0000
Message-ID: <384404.c2894328314@nixpkgs.nixlore.dev>
In-Reply-To: <384404@nixpkgs.nixlore.dev>
References: <384404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384404#issuecomment-2894328314
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tcurdt 
If I understand this correctly, the server requires a private key which is used to connect to clients, additional public keys may be also specified to pass to clients, the build fails without any private key specified.

Anyone with the private key (which would be available in nixpkgs binary cache) could connect to clients, which would be a security risk. I'm not sure why the server doesn't generate the private key at run-time instead of needing it before compiling, the only secure way to merge this into nixpkgs would be to disable building it in binary cache and I don't know if there is a way to do that.
