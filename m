From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 12:33:26 +0000
Message-ID: <296679.c2025078733@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2025078733
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Casey Link ***@***.***> writes:

> @Ramblurr requested changes on this pull request.
>
> Nice work @bhankas I think we are almost there.
>
> I made a few comments to the PR.. but I also have some further suggestions. I
> coded them up and pushed them to [my nixpkgs ocis
> branch](https://github.com/Ramblurr/nixpkgs/commit/70b2ee9c1274c5a123c13687b3b883678403c2c6)

Thanks! I fixed the small ones quickly enough, but haven't yet checked
out your branch.

> In particular the changes I'm suggesting:
>
> * In the nixos test file: use headless firefox to verify that logging in
> actually works. This better verifies that ocis is actually running and working
>   *  I'm so amazed how fast and simple the nixos integration tests are.. it's really awesome

Yes! Always wondered why people went on about NixOS tests, but writing
one and actually witnessing it in action is quite something!

> * Adds a `ocis-init.service` to run `ocis init`, optionally with a
> `cfg.adminPasswordFile` to set the admin password (otherwise it is randomly
> generated and spit out into the journal)
> * Adds systemd hardening options to the systemd services
> * Fixes the other issues I mentioned in the PR review

After having to go through the service docs and actually getting the
bloody thing to start up has me unsure on `ocis-init.service`. We
want users to be configuring their ADMIN_PASSWORD declaratively and put
it in their config using something like sops-nix/agenix. Running an
imperative operation that creates a config, which can easily get
lost/moved/deleted in sea of other files (e.g. impermanence) is undesired,
especially for a service that is intended to not lose users' files,
that'd be ironic :)

> Finally: I hope I'm not stepping on your toes or anything by suggesting such a
> big change like this. Feel free to copy the changes into this PR, no need to
> credit me.

No problem, always nice to have someone to work with than otherwise :)

I will probably be able to take a look at your branch later today, but the weekend
will probably be busy for me to make big changes. If you feel your
branch is further along, I don't mind closing this PR and going with
yours, no feelings hurt :)

> I'm also happy to be added as a maintainer if you want.

Thanks, I've added you in maintainers.

> My plan this week was to submit a nixos module for ocis, so it's nice we are
> able to collaborate on it together.

Definitely. Let me know what you think.

--
