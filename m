From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh PasswordAuthentication should default to "false"
Date: Fri, 09 Feb 2024 21:14:01 +0000
Message-ID: <279808.c1936611805@nixpkgs.nixlore.dev>
In-Reply-To: <279808@nixpkgs.nixlore.dev>
References: <279808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279808#issuecomment-1936611805
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to set a warning message if the flag is not explicitly set?

Not with the current option definition, but you could set the option type to be `nullOr bool`, allowing for a third "unset" state, that would result in a warning before defaulting to either true or false.

I agree with the points mentioned before though, this is not a sane default for most people. If you need this to be the default to meet some kind of regulation or specification (or for any other reason), I suggest you create an out-of-tree module that sets these stricter defaults, so people can import it.
