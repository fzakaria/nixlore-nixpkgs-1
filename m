From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-way: pull source from github to be able to run unit tests
Date: Mon, 12 May 2025 07:49:16 +0000
Message-ID: <405637.c2871267149@nixpkgs.nixlore.dev>
In-Reply-To: <405637@nixpkgs.nixlore.dev>
References: <405637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405637#issuecomment-2871267149
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we actually run the tests, it seems they are failing on Darwin with
```
       0: \u{1b}[91mClipboardError: Couldn\'t copy to clipboard - No such file or directory (os error 2): is pbcopy available? Also check your `copy_cmd` settings (pbcopy)\u{1b}[0m
```
So it would be good to set `doCheck = !stdenv.hostPlatform.isDarwin;` and add `meta.platforms = lib.platforms.unix;`
