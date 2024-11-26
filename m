From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Tue, 26 Nov 2024 02:18:00 +0000
Message-ID: <310484.rc1857657221@nixpkgs.nixlore.dev>
In-Reply-To: <310484.rc1855173250@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.rc1855173250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1857657221
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/password-option-override-ordering.nix b/nixos/tests/password-option-override-ordering.nix
> @@ -0,0 +1,151 @@
> [...]
> +          machine.wait_until_succeeds("[ $(fgconsole) = 2 ]")
> +          machine.wait_for_unit("getty@tty2.service")
> +          machine.wait_until_succeeds("pgrep -f 'agetty.*tty2'")
> +          machine.wait_until_tty_matches("2", "login: ")
> +          machine.send_chars("egon\n")
> +          machine.wait_until_tty_matches("2", "login: egon")
> +          machine.wait_until_succeeds("pgrep login")
> +          machine.sleep(2)

Actually I spent some time digging around / testing while I was deduplicating the code and it turns out it's easy to drop the sleep. I'll plan to send some PRs to drop the sleeps from `shadow.nix` and any others I find to speed up tests in the future.
