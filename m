From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `loginctl` user lingering configuration revisited
Date: Fri, 20 Oct 2023 14:14:30 +0000
Message-ID: <261319.c1772820307@nixpkgs.nixlore.dev>
In-Reply-To: <261319@nixpkgs.nixlore.dev>
References: <261319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261319#issuecomment-1772820307
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] changes are backward compatible *(compared to the situation before #260248)*
- [x] removed options are declared with `mkRemovedOptionModule` *(not applicable here)*
- [x] changes that are not backward compatible are documented in release notes *(not applicable here)*
- [x] module tests succeed *on x86-64*
- [x] options types are appropriate
- [x] options description is set
- [ ] options example is provided
- [x] documentation affected by the changes is updated *(none)*

##### Possible improvements

*   The mechanism does not work on bootup:

    > stage-2-init: disabling lingering for user(s) 'user2'
    > stage-2-init: System has not been booted with systemd as init system (PID 1). Can't operate.
    > stage-2-init: Failed to connect to bus: Host is down

    Instead of calling `loginctl`, one might add/remove the files in `/var/lib/systemd/linger` directly, but I'm wondering if changing lingering settings in the activation script is a good idea at all: Can we even be sure that `/var/lib/systemd/linger` is avaliable in the initrd?  It might get mounted later, by non-initrd systemd.

    Maybe it would be better to implement this as an ordinary systemd service:

    *   It would have to run before `logind`, but after `/var/lib/systemd/linger` gets mounted (can be ensured with `RequiresMountsFor=...`).
    *   It should be restarted on `nixos-rebuild switch`.
    *   It would need to be able to control lingering with `loginctl` (if `logind` is already running), or by adding/removing files in `/var/lib/systemd/linger` by hand (if `logind` is not running yet).
    *   As an ordinary system service, it would benefit from the parallelism of services at bootup.

*   The test succeeds, but it should probably be listed in `all-tests.nix`.  Given the problem at bootup, maybe we should also test a change of lingering settings at boot.


##### Comments

I strongly support this pull request: I have users that would like to control their lingering by themselves, and #260248 broke this.  Also I like the trinary design of the option: It's quick and clear!
