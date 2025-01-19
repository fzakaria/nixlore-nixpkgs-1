From: "ozone" <ozone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foot: bash integration results in undesirable characters (`e]133;C`) before the output of any command in gnome-terminal
Date: Sun, 19 Jan 2025 14:05:16 +0000
Message-ID: <374613.c2600875882@nixpkgs.nixlore.dev>
In-Reply-To: <374613@nixpkgs.nixlore.dev>
References: <374613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374613#issuecomment-2600875882
X-GitHub-Login: ozone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nobody-alias-N, I respectfully disagree. The `foot.enableBashIntegration` setting should only control the bash integration with the foot terminal, and not affect other terminals. The issue is evident in the gnome-terminal because it does not handle `\e]133;C\e\\' gracefully (terminals aren't required to do so), but the setting should not control the bash integration for all terminals.

And just to be clear: I do not source `PS0+='\e]133;C\e\\'`, the integration does and that is the issue. Please see steps to reproduce.
