From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update-source-version: escape ampersand in new url
Date: Thu, 15 May 2025 16:00:52 +0000
Message-ID: <407260.c2884344760@nixpkgs.nixlore.dev>
In-Reply-To: <407260@nixpkgs.nixlore.dev>
References: <407260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407260#issuecomment-2884344760
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sed (well, POSIX regexp) is pain. `[\]` will match a backslash, not escape anything, so `[\]]` means a backslash followed by a closing bracket. If you want to match `]`, it needs to be the first item in the square brackets. Similarly, `-` needs to be first or last to avoid the special meaning of range.

**Edit:** But it does not appear that it is necessary to escape `]`:

```ShellSession
$ echo ']ab]]c' | sed -e 's|]|>|g'
>ab>>c
```
