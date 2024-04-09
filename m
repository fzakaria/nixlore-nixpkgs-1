From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add parseLinuxConfig, linuxManualConfig: refactor readConfig
Date: Tue, 09 Apr 2024 12:39:57 +0000
Message-ID: <299926.c2045091083@nixpkgs.nixlore.dev>
In-Reply-To: <299926@nixpkgs.nixlore.dev>
References: <299926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299926#issuecomment-2045091083
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last week I investigated how kernel parses the `.config` file and wrote two simple tools to convert `.config` to structured config accepted by `buildLinux` (<https://github.com/linyinfeng/conf2nix>).

I realized that there are gaps between `.config` and structured config. **Without parsing the full Kconfig source, there is no way to properly parse `.config` and convert it to structured config.** So I'm going to close this PR, and try to maintain some separate tools to help developers maintaining huge structured config.

1. In nixpkgs, structured config is used in [generate-config.pl](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/generate-config.pl) to interactively answer questions in make config (precisely make oldaskconfig). While the `.config` file is not directly related to prompt and answer, whether a symbol will be written to `.config` is controlled by a complex `SYMBOL_WRITE` flag. Also, the question information is only available in Kconfig source.
2. Parsing process of `.config` is directed by the type of symbols, which only available in the target Kconfig source. <https://github.com/torvalds/linux/blob/20cb38a7af88dc40095da7c2c9094da3873fea23/scripts/kconfig/confdata.c#L236>
