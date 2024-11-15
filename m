From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 15:57:42 +0000
Message-ID: <355785.rc1844098452@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1841994520@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1841994520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1844098452
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh

@Scrumplex I was able to use a different approach (generating it from inside buildPhase) to similarly merge the startup script .sh file into the derivation, without the infinite recursion problem, as well as using wrapProgram's --run flag as requested. Could you check if it's good enough?

Note that just `--run "[script]"` is not enough! I need to add an `echo $(pwd)` to the end of the script, and then add `--run "cd \$([script])"` to the wrapper.

(also note that makeBinaryWrapper has no --run opsion, so I had to go back to makeWrapper)

The reason for that is probably the way wrapProgram's --run runs the script. It calls the preStartup script from its generated file (as opposed to putting the content of the script inside the same file). This means that the pre startup script's "cd" line has no effect at all over the rest of the wrapper script, and neither will any variables. So, at this state, the prestartup script is entirely useless and as such PV crashes at launch.

In order for this to work, we need the wrapper-generated script to run "cd $([script])" (having added an  `echo $(pwd)` line to the end of the preStartup script) instead of just "[script]", and doing it as `--run "cd \$([script])"` achieves just that!
