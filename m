From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 31 Jan 2025 16:34:04 +0000
Message-ID: <372170.c2627762891@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2627762891
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c That sounds alright then. My apologies for putting you on the spot. It seems that I missed the subtlety of putting a higher bar on the module system itself. I feel like a solution without significant module system changes would have been viable.

I think we have these three requirements for prefix naming:
1. single config file is not too noisy
2. multiple config files are supported
3. going from a single config file to two or more is not a breaking change

A prefix scheme like the following would satisfy all of the above, at the cost of having two prefixes for "settings".
- `config.<setting>`
- `configs.<file>.<setting>`
- `configFiles.<file>`
(where I would think of `<name>` as being hardcoded by the service, not free-form like `attrsOf`.)

Unfortunately `configOptions` is already plural, and `config` would require that users specify `config.config` because `config` is a keyword in module syntax. `settings` is also plural.

I guess `s/config/configuration` would fit the bill.

Another alternative is to compromise on (1) and require prefixes `settings.default.<setting>` or `settings."foo.toml".<setting>` anyway.

Or how about this?
- `settings.<setting>`
- `settingsGroups.<file>.<setting>`
- `settingsFiles.<file>.<setting>`

Also I think it might be ok to use `settings.<file>.<setting>` if we already know in the first version of the module that the settings are spread across more than one file.
I guess another detail is whether `<file>` should include the extension, and if not, whether that's for `settingsGroups` or for `settingsFiles` as well.

That's all I have for now.
I think it got better towards the end. Wdyt?
