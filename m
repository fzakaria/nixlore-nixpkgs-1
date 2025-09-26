From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Fri, 26 Sep 2025 23:15:17 +0000
Message-ID: <262427.c3340756127@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-3340756127
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michaelbrusegard  Hmm.  I think the only difference between current unstable and my branch at this point would be the `homebridge-config-ui-x` version, which is now on `5.6.0` on unstable, vs `5.1.0` when this was merged. (latest is `5.7.0` but I haven't gotten around to getting that PR up)

I know it was pretty tricky to get the UI process to find the main homebridge executable, and the service preStart script tries to setup a common directory for them to live so that it's discovered properly.  Though, that code is the same between unstable and this PR's branch.

I think the first thing to check though would be to see if that script is working right.  Best way to check would be to see if you have a `homebridge-packages` directory in `/var/lib/homebridge`, and that there is 2 symlinked directories in there to homebridge and the UI package, after attempting to start the homebridge service.  Should look something like this:

```
❯ ls -l /var/lib/homebridge/homebridge-packages
lrwxrwxrwx - root 24 Sep 20:16  homebridge -> /nix/store/g7270k1rqwhki17jmgchqw4pblmpmqdz-homebridge-1.11.0/lib/node_modules/homebridge
lrwxrwxrwx - root 24 Sep 20:16  homebridge-config-ui-x -> /nix/store/yyyadbwb0dkv5ylv547qb206hy97vk7w-homebridge-config-ui-x-5.7.0/lib/node_modules/homebridge-config-ui-x
```
