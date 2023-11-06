From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider renaming `environment.variables` to `environment.shellVariables`
Date: Mon, 06 Nov 2023 18:48:10 +0000
Message-ID: <265890.c1795919668@nixpkgs.nixlore.dev>
In-Reply-To: <265890@nixpkgs.nixlore.dev>
References: <265890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265890#issuecomment-1795919668
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another approach I also considered is to fold `environment.sessionVariables` into `environment.variables` so `environment.variables` always gets sourced by PAM and then deprecate `environment.sessionVariables`, but that seems a lot more likely to break people's existing configurations without notice.

It also seems like it would be harder to cleanup hacks that rely on sourcing bash's `/etc/profile`.
