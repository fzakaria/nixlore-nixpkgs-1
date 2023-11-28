From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add writable option to services.ttyd
Date: Tue, 28 Nov 2023 14:34:20 +0000
Message-ID: <268504.c1829965036@nixpkgs.nixlore.dev>
In-Reply-To: <268504@nixpkgs.nixlore.dev>
References: <268504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268504#issuecomment-1829965036
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I'd be against purposefully being insecure

[06kellyjac](https://github.com/06kellyjac) I don't think this is a secure/insecure thing. Without writeable the service that the service provides makes no sense.
Eg. ttyd service is set to run login https://github.com/NixOS/nixpkgs/blob/47a0bcedb1f12363480ffcf5f923f95fb350a068/nixos/modules/services/web-servers/ttyd.nix#L185-L194 and if it is set to not writeable you can't put in your username/password and log in into the server. Which kind of makes it useless.
