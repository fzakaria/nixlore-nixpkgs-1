From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider renaming `environment.variables` to `environment.shellVariables`
Date: Sat, 08 Jun 2024 17:46:08 +0000
Message-ID: <265890.c2156118419@nixpkgs.nixlore.dev>
In-Reply-To: <265890@nixpkgs.nixlore.dev>
References: <265890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265890#issuecomment-2156118419
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Makrennel It's slightly off topic, but it's a good point! It looks like it was added for convenience: https://github.com/NixOS/nixpkgs/pull/30418? Now that you mention it though, it seems to cause more trouble than it's worth.

Getting back to the main reason I opened this though, I really think that the shell hook-in behaviour for `environment.variables` is a bad default. It looks like it's still needed for edge-cases like @bjornfor has run into, but the naming is misleading for something that should be treated more like an exception.

I think it would be way clearer if we just renamed `environment.variables` -> `environment.shellVariables`, and aliased `environment.sessionVariables` -> `environment.variables` to emphasize that PAM should be the preferred way to set environment variables.
