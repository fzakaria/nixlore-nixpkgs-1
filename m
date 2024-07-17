From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: authelia: error loading secret permission denied
Date: Wed, 17 Jul 2024 21:30:39 +0000
Message-ID: <325374.c2234355194@nixpkgs.nixlore.dev>
In-Reply-To: <325374@nixpkgs.nixlore.dev>
References: <325374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325374#issuecomment-2234355194
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac

> Set the owner of the secret to match the authelia instance. This is the best (least priviledged) method as only the relevant service can access the file.
If multiple services need the same file you could look at putting each user in a group.

Yes, except instead of altering the original secret that the user provided, we could copy that to a path that only the current authelia instance user can access.

> I would also advise pulling the user from config. rather than hardcoding it to a string.
Note the docs that each instance gets a user and is in the format authelia-<name> where name is what you chose for the instance. In this case main so authelia-main.

Maybe I don't understand your point, I think the current implementation is good: if user is not specified, then `authelia-<name>` user will be created, otherwise the end user is responsible for managing the provided user.

> If you did not face this difficulty with other services then they may be running with excessive access e.g. root. Or maybe the difficulty is just due to there being not just 1 authelia user but one per instance?

Other services I use work with agenix out of the box, usually only some bootstrap script or systemd has root access, never the whole service. The fact that authelia is using multiple users doesn't really affect it.

> Edit: I didn't spot that mention of transmission but personally I don't like that it uses elevated permissions to make a duplicate copy of your secret.

I do agree that running authelia (or any service really) under root is a very bad idea. However I think running some bootstrap script (like copying a secret to an authelia's directory) as root is fine.
Just to give you a few more examples how the modules I use solve this:
- github-runner: [copies tokenFile secrets](https://github.com/nixos/nixpkgs/blob/nixos-unstable/nixos/modules/services/continuous-integration/github-runner/service.nix#L113-L118)
- ddclient: [copies the whole config file](https://github.com/nixos/nixpkgs/blob/7e7c39ea35c5cdd002cd4588b03a3fb9ece6fad9/nixos/modules/services/networking/ddclient.nix#L32-L41)
- miniflux: [uses EnvironmentFile](https://github.com/nixos/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/miniflux.nix#L106) (using this would require some upstream changes to authelia)

>  I'd start thinking about what secret I could provide to jq to make it do something else or maybe messing with cfg.user so it escapes the quotes around it and do extra fun things. You could argue most of this requires access to change the nix config anyway and jq has a pretty good track record of very few CVEs 🤷 But there is also the auditability angle of looking at the age secrets and thinking "ok this isn't readable to anyone other than root" but there's a duplicate somewhere else on your machine you might never notice.

As you said I'd argue with changing and applying a nix config requires elevated privileges, with that power one could do much bigger damage to a system than stealing authelia secrets. In my opinion the duplicated secret files (eg. by transmission) are reasonable to exist due to this permission issue, and are only readable by root and a transmission user. I don't think duplicating a well protected file will cause security issues. For someone who just recently got into agenix might not even know that their encrypted secrets are decrypted and readable by root under /run/agenix.
