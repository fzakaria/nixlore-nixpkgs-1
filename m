From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpinyin: replace db with kyotocabinet for reproducibility
Date: Wed, 03 Sep 2025 08:14:28 +0000
Message-ID: <398909.c3248167994@nixpkgs.nixlore.dev>
In-Reply-To: <398909@nixpkgs.nixlore.dev>
References: <398909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398909#issuecomment-3248167994
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I asked in the Chinese user matrix room but got no response. Most Chinese users use fcitx5.

Cool, that's good.

> I tested the converter on the user dict in `~/.cache/ibus/libpinyin` and it works.
> 
> ```
> $ /nix/store/2138c6fc0awx6vjidscak4c2c2ri9j15-bdbtokyotodb/bin/bdbtokyotodb table-user.db out.kc
> BDB0641 __db_meta_setup: table-user.db: unexpected file type or format
> BDB1565 DB->cursor: method not permitted before handle's open method
> BDB1565 DB->sync: method not permitted before handle's open method
> ```

Perhaps we should add a mention of this change in the release notes and in https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574 and then merge? something like:

> libpinyin, which is used for Chinese character input, has migrated from the unmaintained BDB database format to the newer KyotoCabinet database format. If you want to migrate your user input statistics you can consider using [bdbtokyotodb](https://codeberg.org/raboof/bdbtokyotodb).
