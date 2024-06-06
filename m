From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Thu, 06 Jun 2024 01:25:23 +0000
Message-ID: <316934.c2151233635@nixpkgs.nixlore.dev>
In-Reply-To: <316934@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#issuecomment-2151233635
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The given arguments seem fair to me however I'm a bit worried of re-introducing weak cryptography primitives by default. This seems like a regression and I would not be surprised if we end up getting issues from people getting suddenly a worse reports from <INSERT_YOUR_FAVORITE_COMMERCIAL_AUTOMATIC_PENTEST_TOOL> (or things like `ssh-audit` as shown in this PR).

I agree there's a risk here, and we should enable users who have compliance/personal-driven reasons to easily manage that.

In some cases I think it's reasonable to expect the user to take on ownership of this config, but it'd be nice if we could offer some abstractions to help manage that.

> We might have a middle ground solution that makes things easier for users wanting to harden their systems while not making it worse for users relying on the default values: sshd allows you to add or remove items from its default values using the + or - characters at the beginning of the list.
For example, right now at the top of your PR I can have services.openssh.settings.Macs = ["-hmac-sha1" "hmac-sha1-etm@openssh.com" "umac-64@openssh.com"]; and hmac-sha1 / hmac-sha1-etm@openssh.com / umac-64@openssh.com will be removed from the available MACs (I agree it feels a bit like a hack 😄 and maybe we should expose an nicer way to control that?).

I like this idea. It's a bit risky as-is, since "-" doesn't compose well with nix's lists. To explain what I mean, first let's look at [sshd_config](https://man7.org/linux/man-pages/man5/ssh_config.5.html):
```
If the specified list begins
with a ‘+’ character, then the specified algorithms will
be appended to the default set instead of replacing them.
If the specified list begins with a ‘-’ character, then
the specified algorithms (including wildcards) will be
removed from the default set instead of replacing them.
If the specified list begins with a ‘^’ character, then
the specified algorithms will be placed at the head of
the default set.
```
This means if we have
```
{
  // nixos/modules/services/networking/ssh/sshd.nix
  // Potentially guarded by an option, but whether it is isn't important for this example.
  services.openssh.settings.Macs = lib.mkFirst ["-hmac-sha1"]; # remove MAC
}
{
  // my-personal-sshd.nix config
  services.openssh.settings.Macs = ["hmac-sha2-256-etm@openssh.com"]; # add my favourite MAC
}
```
then these will accumulate to:

`Macs -hmac-sha1,hmac-sha2-256-etm@openssh.com`

... and now your favourite MAC is unexpectedly disabled (since a "-" at the beginning will exclude all algorithms listed)!

But as you say, maybe there's a way to more nicely expose that?

Maybe expose a union-like option, with four alternatives:
* `default` (which doesn't set "MACs")
* `additions` (which uses the "+" syntax)
* `deletions` (which uses the "-" syntax)
* `list` (which uses types.list semantics)

We'd have an assertion that only one alternative can be used at a time.

Do we have any precedent for that sort of thing? Does it work? Is it too complex/overengineering? RFC42 and https://github.com/NixOS/nixpkgs/issues/51630 discuss this in a wider sense.

I'll put this PR into draft while we try to answer that.
