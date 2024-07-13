From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Sat, 13 Jul 2024 14:55:21 +0000
Message-ID: <299309.c2226941289@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2226941289
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally found a way to make the default value of `address` work with `host`/`port`/`path`!!!

Instead of trying to modify whether we set the default value of `address` depending on whether the others have been set, we can instead take the `instance.settings` attribute set and remove the `address` value if the others have been set, before passing it to the YAML formatter.

This seems to work well:
- Setting any of the old settings displays a warning, and `address` does not appear in the config file
  - The warning is per-instance (i.e. only the instances that use the old settings will trigger a warning, one for each)
  - The warning indicates which instance defines the old settings (e.g. `Please replace services.authelia.instances.main.settings.{host,port,path} with services.authelia.instances.main.settings.address, before release 5.0.0`)
- Not specifying the old settings, and either setting or leaving as default `address` does not display any warning, and the value is set in the config file

This now means that this PR now does not bring any breaking change!

Thanks again @bendlas for all the comments and ideas to make this work
