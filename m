From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `regreet` crashing before launch: couldn't create log file '/var/log/regreet/log': Permission denied
Date: Mon, 29 Jan 2024 08:36:44 +0000
Message-ID: <284650.c1914206374@nixpkgs.nixlore.dev>
In-Reply-To: <284650@nixpkgs.nixlore.dev>
References: <284650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284650#issuecomment-1914206374
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I see the problem. The directory is only writable by the user, and it's set to `greeter` (should not have been hardcoded), when in reality it should be `kiara`. I'll make a PR that fixes it.
