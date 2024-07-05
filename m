From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Fri, 05 Jul 2024 23:56:22 +0000
Message-ID: <318599.c2211515713@nixpkgs.nixlore.dev>
In-Reply-To: <318599@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2211515713
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I believe some clarifications are needed.
Here's a brief summary bringing more context to this pull request.


### Purposes of these changes, security aspect

The fcgiwrap module had the following flaws:

1. The fcgiwrap daemon and all scripts it spawned were executed as a single
   user (happening to be root by default).

2. Its control socket was not protected, allowing any user to make the fcgiwrap
   daemon execute any program. The user/group options were also not doing as
   described: they were setting the forking user instead of restricting who had
   access to the control socket.

While already problematic when taken separately, both of these flaws combined
allowed any local user to execute any program as root on the machine.

Hence the security aspect of this pull request with the matching tag, and open
discussions on finding a possibly partial, non-disruptive, mitigation that
could be backported to the stable channel.

(I also reached out privately to a member of the security team prior to posting
this pull request, to confirm whether it was acceptable to post this in
public.)


### On the API breakage / refactor

The fcgiwrap options are consumed by several other modules within nixpkgs (such
as cgit, smokeping, etc).

Those modules were able to share the same instance "thanks to" the flaws listed
above (1. running as root allowing to ignore file ownership, and 2. everyone
being able to use the control socket).

As such, changing the default user and/or fixing the control socket ownership
and permissions would have broken those consumer modules.

Taking into account those constraints, it was not possible to continue sharing
a single global fcgiwrap instance without the issues above.

(It is to be noted that the sourchut module was already avoiding this issues by
definig its own internal instance, avoiding the fcgiwrap module altogether.)

Breaking API changes to support isolated instances were therefore introduced
to the fcgiwrap module so that other consumer modules would remain usable.


### Migration handling

An implicit mapping from the previous options to a default instance was first
considered, using `mkRenamedOptionModule`. This however had the following
issues:

- The defaults of the old and the new corresponding user option do not match,
  causing breakage as old consumers would expect root instead of a dynamic
  user. Setting root as the default for the new options would have simply moved
  the footgun.

- The previous user/group options were not doing as described, making it
  unclear to which option they should have implicitly mapped to.

- `mkRenamedOptionModule` was incompatible with the use of an attrset option
  for the different instances due to the namespace overlap.

In any case, some manual intervention by system administrators is still
necessary no matter what: file ownership and permissions would have to be
corrected instead of relying on root being able to access everything and
hiding the issue.

As per the usual guidelines, both the breaking changes and migration
instructions were already added in the release notes in this pull request.

Complementing those further, I propose adding migration instructions on errors
in this follow-up pull request: https://github.com/NixOS/nixpkgs/pull/324923.
