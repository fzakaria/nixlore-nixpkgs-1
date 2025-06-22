From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/actual: explicitly create user and group
Date: Sun, 22 Jun 2025 14:05:15 +0000
Message-ID: <418909.c2994233742@nixpkgs.nixlore.dev>
In-Reply-To: <418909@nixpkgs.nixlore.dev>
References: <418909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418909#issuecomment-2994233742
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After looking further, yes I agree this would break existing installations as DynamicUser UID/GIDs have their own range and I can't tell if SystemD would correct ownership.
> 
> Perhaps I misunderstand DynamicUser as I'm not familiar with it. I was setting up either impermanence or certs for Actual and configured it as actual:actual, but got errors that the user and group did not exist, ergo creating the user.

For impermanence you can persist /var/lib/private/actual owned by root. Systemd will dynamically allow the ephemeral user to access its state directory. If you want to pass secrets, use systemd's `LoadCredential=` which can load secrets owned by root and expose them to the service
