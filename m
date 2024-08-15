From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: awscli2
Date: Thu, 15 Aug 2024 01:02:36 +0000
Message-ID: <334730.c2290193452@nixpkgs.nixlore.dev>
In-Reply-To: <334730@nixpkgs.nixlore.dev>
References: <334730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334730#issuecomment-2290193452
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last update was at https://github.com/NixOS/nixpkgs/pull/330602

It looks like it worked at the time:

https://logs.ofborg.org/?key=nixos/nixpkgs.330602&attempt_id=f803086a-f564-442b-bb67-a92405ddb636

If I run the code from the PR commit directly, the build passes.

```
[shana@aya:~/programming/nixpkgs]$ nix log .?ref=8690f8722d23a388d96c15fe6d76472d9a954db2#awscli2 | tail
warning: AWS error fetching 'nix-cache-info': The specified bucket does not exist
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============ 4098 passed, 1 skipped, 2 warnings in 70.95s (0:01:10) ============
Finished executing pytestCheckPhase
pytestCheckPhase completed in 1 minutes 13 seconds
@nix { "action": "setPhase", "phase": "pytestcachePhase" }
Running phase: pytestcachePhase
@nix { "action": "setPhase", "phase": "pytestRemoveBytecodePhase" }
Running phase: pytestRemoveBytecodePhase
```
