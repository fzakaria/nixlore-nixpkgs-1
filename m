From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: 4169 -> 4180, sublime4-dev: 4175 -> 4178
Date: Sun, 15 Sep 2024 12:23:09 +0000
Message-ID: <342020.r2305350358@nixpkgs.nixlore.dev>
In-Reply-To: <342020@nixpkgs.nixlore.dev>
References: <342020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342020#pullrequestreview-2305350358
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Opening a text file in Nautilus no longer opens Sublime Text with 4178 on GNOME Shell X server session. The following is logged in the journal:

```
sublime_text.desktop[819681]: Failed to receive exit code from application
```

Downgrading makes it able to open again.

**Edit:** I get the same when running it from terminal, do not even have to specify path – as long as a Sublime Text is running:

```
$ subl
Failed to receive exit code from application
```

**Edit:** Looks like the issue might have been caused by Nautilus trying to launch the globally installed Sublime. If I run `result/bin/subl` it works okay.
