From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytestCheckHook: fix Bash heredoc EOF outside subshell
Date: Sun, 04 May 2025 18:16:02 +0000
Message-ID: <403973.c2849347660@nixpkgs.nixlore.dev>
In-Reply-To: <403973@nixpkgs.nixlore.dev>
References: <403973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403973#issuecomment-2849347660
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh my, I hate bash...
>
> ```
> $ cat <(cat <<EOF)
> foo
> EOF
> bash: warning: command substitution: 1 unterminated here-document
> > > foo
> ```
>
> So bash complains about the unterminated here-doc, but still proceeds to work perfectly fine with it.

I filed an issue (koalaman/shellcheck#3199) to ShellCheck, the missing (?) syntax checker for Bash.
