From: "Makrennel" <Makrennel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider renaming `environment.variables` to `environment.shellVariables`
Date: Fri, 07 Jun 2024 22:28:25 +0000
Message-ID: <265890.c2155652041@nixpkgs.nixlore.dev>
In-Reply-To: <265890@nixpkgs.nixlore.dev>
References: <265890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265890#issuecomment-2155652041
X-GitHub-Login: Makrennel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is kinda off-topic for this discussion, but I feel like the current behaviour of `environment.sessionVariables` is very strange. It forces you to treat it as if you were declaring environment variables for your shell, but if I'm understanding correctly it applies twice - once in `/etc/pam/environment` and another time in `/etc/profile`? At least that's the way it seems to me.

For example, if I wanted to, for some reason, change my `HOME` variable such as `HOME=${HOME}/Local` it would result in something like `/home/alice/Local/Local` rather than `/home/alice/Local`. If I were using a normal `/etc/security/pam_env.conf` file this wouldn't at all be a problem - I could do `HOME   DEFAULT=@{HOME}/Local` and it wouldn't then also run when `/etc/profile` is parsed.

Would it not be better to properly separate `environment.sessionVariables` and `environment.variables` as they do not do the same thing? The "pam style variables" also serve a slightly different function to environment variables within the pam_env file - you can set `HOME` and use it within `pam_env.conf` as `${HOME}`, but you can still use the `@{HOME}` variable within `pam_env.conf` to set other variables.

Sorry if this is a little off topic, I'm just not sure what purpose there was in merging `environment.sessionVariables` and `environment.variables` in the first place.
