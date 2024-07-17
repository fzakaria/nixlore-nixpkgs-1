From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: authelia: error loading secret permission denied
Date: Wed, 17 Jul 2024 09:51:59 +0000
Message-ID: <325374.c2232903483@nixpkgs.nixlore.dev>
In-Reply-To: <325374@nixpkgs.nixlore.dev>
References: <325374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325374#issuecomment-2232903483
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I wouldn't call this a bug in the module, this is just the reality of using age and linux file permissions.

There are a couple options here:

Set the owner of the secret to match the authelia instance. This is the best (least priviledged) method as only the relevant service can access the file.
If multiple services need the same file you could look at putting each user in a group.
I would also advise pulling the user from `config.` rather than hardcoding it to a string.
Note the docs that each instance gets a user and is in the format `authelia-<name>` where name is what you chose for the instance. In this case `main` so `authelia-main`.

https://search.nixos.org/options?channel=24.05&show=services.authelia.instances.%3Cname%3E.user&from=0&size=50&sort=relevance&type=packages&query=Authelia

Option two would be to change the authelia instance user to something else. You could have multiple authelia instances with the same user but this is not advised.
You could also just set the user to "root" and then it'll have access to the file but that is super not advised and a very bad idea.

Option three you could change the permissions on the secret to be readable by any user. Also a very bad idea and is counter to the idea of secrets but not quite as bad as running authelia as root.

---

If you did not face this difficulty with other services then they may be running with excessive access e.g. root. Or maybe the difficulty is just due to there being not just 1 `authelia` user but one per instance?

Either way thank you for raising the issue anyway as I'm sure someone else might run into this.

Maybe at some point we can get around to adding more details to the docs/manual/wiki.

Edit: I didn't spot that mention of transmission but personally I don't like that it uses elevated permissions to make a duplicate copy of your secret. I'd start thinking about what secret I could provide to `jq` to make it do something else or maybe messing with `cfg.user` so it escapes the quotes around it and do extra fun things. You could argue most of this requires access to change the nix config anyway and `jq` has a pretty good track record of very few CVEs :shrug: But there is also the auditability angle of looking at the age secrets and thinking "ok this isn't readable to anyone other than root" but there's a duplicate somewhere else on your machine you might never notice.
