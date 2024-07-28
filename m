From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Sun, 28 Jul 2024 12:50:17 +0000
Message-ID: <310474.c2254508188@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2254508188
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @gador Is it ok to create /opt? I do not think we should do these thing to pullute the user environment because no programs do that.
> 
> I believe you misunderstood me: Your code binds the _host_ `/var/lib/todesk` to the _virtual_ and _simulated_ FHS compliant filesystem created by `bubblewrap`  under `/opt`. There is no `/opt` created on the _host_  filesystem. 
> 
> The change I'm asking about is to not call `bubblewrap` in your package definition, but to use `nix` own wrapper, called `pkgs.buildFHSEnv` to wrap the call to `bubblewrap`.
> 
> You did a lot of work that is duplicated and already present in `pkgs.buildFHSEnv`. Also this takes care of what files from `/etc/` need to be present etc. 
> 
> Your package (as it is now) does _not_  write to the _host_  `/opt` but simulates `/opt` for your package and bind-mounts `/var/lib/todesk` there.
> This does not change with `pkgs.buildFHSEnv`. `pkgs.buildFHSEnv` just replaces your  `bubblewrap` with `nix` owned wrapper for `bubblewrap` 

Will be done later.
