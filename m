From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: support cross compilation
Date: Wed, 25 Oct 2023 07:43:22 +0000
Message-ID: <263175.c1778696061@nixpkgs.nixlore.dev>
In-Reply-To: <263175@nixpkgs.nixlore.dev>
References: <263175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263175#issuecomment-1778696061
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> substituteInPlace the host ssh over this line ssh = find_program('ssh', required: false)

That seems brittle. I'd rather have the patch create `@PATTERN_FOR_SEARCH_REPLACE@` and then run substituteInPlace on that.

> it’s a weird patching-a-patch type of thing though: i could instead fold those together and store the single .patch file in nixpkgs. thoughts?

Perhaps it's weird, but it's robust.

Committing a patch to nixpkgs can also work. A variant of this, if the patch is small enough, it can probably just as well be inlined in the expression:

```
let
  sshPatch = builtins.toFile "ssh.patch" ''
    - foo
    + @foo@
  '';
in ...
```

The benefit here is that it's not so easy to forget removing it if it becomes unneeded in the future.
