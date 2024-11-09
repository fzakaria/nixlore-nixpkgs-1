From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a system service for ssh-tpm-agent
Date: Sat, 09 Nov 2024 21:43:12 +0000
Message-ID: <353096.c2466468650@nixpkgs.nixlore.dev>
In-Reply-To: <353096@nixpkgs.nixlore.dev>
References: <353096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353096#issuecomment-2466468650
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently the socket is expected to be at /var/tmp/ssh-tpm-agent.sock.

It is probably possible to [override that hardcoded path](https://github.com/Foxboron/ssh-tpm-agent/blob/de1f3ec662cec4ada17a857af65b6e13c20312c6/cmd/ssh-tpm-hostkeys/main.go#L56) with a `-ldflags="-X 'socket=/run/ssh-tpm-agent/socket'` build-time linker flag without doing a source modification, but that will also be a change to the package itself.
