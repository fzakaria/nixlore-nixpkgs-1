From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: k3s_1_27 -> k3s_1_28
Date: Sun, 18 Feb 2024 12:18:12 +0000
Message-ID: <287782.c1951273656@nixpkgs.nixlore.dev>
In-Reply-To: <287782@nixpkgs.nixlore.dev>
References: <287782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287782#issuecomment-1951273656
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR! I've been busy and lazy and haven't bumped the default recently, thank you for picking it up!

Looking at ofborgs logs, the errors seem real:

```
server # [  928.439558] k3s[6224]: time="2024-02-10T16:32:43Z" level=fatal msg="Failed to validate golang version: kubernetes golang build version not set - see 'golang: upstream version' in https://github.com/kubernetes/kubernetes/blob/dev/build/dependencies.yaml"
```

(from [this link](https://logs.ofborg.org/?key=nixos/nixpkgs.287782&attempt_id=b2ba6cc8-05cd-43d0-9aa4-de023295ca0c)).

And they reproduce for me on this pr with `nix-build -A k3s.passthru.tests`.

I think that means that we want to land https://github.com/NixOS/nixpkgs/pull/287792 before we land this one so the default k3s attribute works.

We accidentally broke 1_28 when https://github.com/NixOS/nixpkgs/pull/286095 merged, so before swapping the default to 1_28 we should fix that.

Apart from waiting on your fix to 1_28 to merge, this looks good to me!
