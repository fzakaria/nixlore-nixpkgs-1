From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 31 Jan 2025 17:15:36 +0000
Message-ID: <372170.c2627842526@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2627842526
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nah, in RFC78 I was trying to drop the module system completely from the low level, not change it, and got enough pushback on that to decide this strategy is not worth the fight. The proposed solution required doing something complicated with the module system instead, and left it on the low level. Which is fair, but aligned badly with my motivation, turns out.
>
> In your guideline proposal, if I take the last part and cut it to
>
> ```
> settingsGroups.<file>.<setting>
> settingsFiles.<file>.<setting>
> ```
>
> is it actually bad that the file name is always listed?

The only downside is that if the module author forgets about `<file>`, they might get stuck on naming requirement 3 later. At least, I don't think we can manage a migration of RFC 42 settings into a sub-option of the old option path. Seems like a tricky problem to develop a `mkRenamedOptionModule` variant for that, if possible.

> On the good side, it highlights the fact that this is RFC42 config-file-associated settings.

It is nicely self-documenting this way. "How do I google `services.foo.settings`' actual docs" was an unnecessarily hard question.
This way the query string (+ "docs") is right in your own config.

How about  an `assertions` assertion that all options below `settingsGroups` have a file extension, i.e. `\.[^.].*$`?
It's a stupid rule, but it does steer module authors onto the right convention most of the time (possible false non-triggering if the format has keys with `.` in them). We could add an option to disable the assertion for rare-ish cases where there's legitimately no extension, like `sshd_config`. I think lacking an extension correlates with not being semi-structured data, which in turn correlates with no nice RFC 42 settings.

If we scrap (1), we could `s/settingsGroups/settings`, reducing some of the noise again.
