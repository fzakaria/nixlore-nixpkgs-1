From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Tue, 17 Sep 2024 15:34:40 +0000
Message-ID: <309025.c2356267116@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2356267116
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the activation script emit a warning if keys are present in any of the home directories?

No, it currently does not.  Is there an existing convention for warnings in activation scripts?  I'm a bit leery of causing alarm fatigue.

In a similar vein, I ~~considered emitting~~ added an eval-time warning when
```nix
with cfg;
   authorizedKeysFiles == [ "/etc/ssh/authorized_keys.d/%u" ] # no authorizedKeysInHomedir or non-default key files
&& authorizedKeysCommand == "none"
&& usersWithKeys == []
&& ((settings.PasswordAuthentication == false && !package.withKerberos) || settings.AuthenticationMethods == [ "publickey" ])
```
where `usersWithKeys` is the existing intermediate value
```nix
lib.attrValues (lib.flip lib.filterAttrs config.users.users (n: u:
  lib.length u.openssh.authorizedKeys.keys != 0 || lib.length u.openssh.authorizedKeys.keyFiles != 0
))
```

There's of course a number of cases where this could have false *negatives,* but statically verifying that a configuration allows users to log in, is an insoluble problem.  *However* I believe this should catch the most common cases, while being nearly-free of false positives:

the only FP case I can think of is to have `hostbased` in `AuthenticationMethods`, and `!PasswordAuthentication`, but host-based auth is a very-uncommon setup and not something which can be done on NixOS out of the box anyhow: the user would need to set up a `security.wrapper` for the `ssh-keysign` helper.
