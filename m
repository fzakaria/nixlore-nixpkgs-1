From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS `apply` script [refactor + feature]
Date: Wed, 08 Nov 2023 17:33:23 +0000
Message-ID: <266290.c1802349932@nixpkgs.nixlore.dev>
In-Reply-To: <266290@nixpkgs.nixlore.dev>
References: <266290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266290#issuecomment-1802349932
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the value in keeping `apply` separate from `switch-to-configuration`?

- No breaking changes.
  - No new bugs in all existing solutions.
  - Not changing responsibilities keeps the legacy logic in `nixos-rebuild` understandable.

- Easy to observe whether a toplevel implements the new behavior
  - Deployment tools opt in to the new behavior - can make their own trade-off. For instance they can disable their own solution for the problem `systemd-run` solves now.

- Separation of concerns.
  - Relevant parts of the deployment process have their own names
  - `switch-to-configuration` would have to re-invoke itself in order to enter `systemd-run`*, which blurs the line of responsibilities.
     - This could be mitigated by first renaming `switch-to-configuration` to something else, and renaming the proposed `apply` to `switch-to-configuration`. Hard to explain, but valid.

- Better name
  - `apply` is short and sweet, just like what it does, compared to `nixos-rebuild`
    - I have an urge to abbreviate to `s-t-c` when writing these things, which wouldn't help anyone. I've seen others do this kind of thing in discussions.
  - `switch-to-configuration` suggests it's only for the `switch` action.

\*: entering `systemd-run` is a requirement for `apply` (or `switch-to-configuration`) to serve as an equally safe backend for other deployment tools (ie not `nixos-rebuild` but most of the other ones). Those should also go through `systemd-run`.


> but there are many unofficial resources that reference `switch-to-configuration`

Indeed that is unfortunate, but we can add a warning that tells what to do (when not invoked via `apply`). The problem is not critical. `switch` behaves like `test`. `boot` might be more serious, but either way it can be solved by running the new command.
The fact that this documentation has been wrong for at least some time seems to suggest that it's not a big problem in the first place, and that can be explained by the fact that normal users use `nixos-rebuild` anyway, and not some internal script - and for a one-off, the `test`-like behavior might be what they want.
