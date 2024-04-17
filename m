From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama fails to run: read only file system
Date: Wed, 17 Apr 2024 06:37:09 +0000
Message-ID: <304531.c2060484669@nixpkgs.nixlore.dev>
In-Reply-To: <304531@nixpkgs.nixlore.dev>
References: <304531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304531#issuecomment-2060484669
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found what the problem is. The ollama service has `DynamicUser = true;` set, which creates a new user for the service and enables some sandboxing that includes making most of the filesystem read-only.

I'm not sure at the moment the best way to fix this without compromising on security, so I'll do some more research on how systemd works, and any relevant systemd options. At worst, I should be able to create a nixos option that disables this sandboxing entirely. If you have any suggestions, I'd be happy to hear them.
