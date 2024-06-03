From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.openssh.authorizedKeysInHomedir breaks gitea SSH authentication
Date: Mon, 03 Jun 2024 14:39:07 +0000
Message-ID: <316851.c2145376113@nixpkgs.nixlore.dev>
In-Reply-To: <316851@nixpkgs.nixlore.dev>
References: <316851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316851#issuecomment-2145376113
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not saying if it's a good/bad way to do things: but you can have the auth command be run when a specific user attempting to connect, rather than on all connections:
```
Match User specific_user
    AuthorizedKeysCommand /path/to/specific_user/command
    AuthorizedKeysCommandUser specific_user
```
