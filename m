From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pdns-recursor: generate configuration in YAML
Date: Thu, 08 May 2025 22:49:03 +0000
Message-ID: <377801.c2864611267@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801#issuecomment-2864611267
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean, what product documentation?
Anyway, I'm worried about this being too much of a breaking change:

I would reword the release note because I think it's a bit confusing. It should clearly warn that
all settings under `services.pdns-recursor.settings` have changed in a backward incompatible way.

Also, given we can easily generate the yaml with `rec_control show-yaml --config recursor.conf`, I think
it might be a good idea to do the following:

1. add a `services.pdns-recursor.old-settings`
2. add a `mkRenamedOptionModule` for `settings` -> `old-settings`
3. add yaml settings under `services.pdns-recursor.yaml-settings`

Then, after one NixOS release, we swap `yaml-settings` with `settings`.

And finally, please don't don't remove all the aliases (`dns.port`, etc.).
