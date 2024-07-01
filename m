From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia disable Open GPU doesn't seem to work on latest Nvidia package (555.58)
Date: Mon, 01 Jul 2024 22:21:44 +0000
Message-ID: <323886.c2201188101@nixpkgs.nixlore.dev>
In-Reply-To: <323886@nixpkgs.nixlore.dev>
References: <323886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323886#issuecomment-2201188101
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When setting open = false;, it should disable the GSP firmware.

This definitely is wrong, if using the open driver the firmware is required, but in theory using the GSP with the proprietary driver will free up resources that the CPU/driver would normally handle.

What I can see happening is adding an option to enable/disable the gsp firmware, with additional defaults/validation for the open driver.
