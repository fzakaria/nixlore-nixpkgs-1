From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] galene-*: init
Date: Fri, 16 May 2025 16:53:55 +0000
Message-ID: <402267.rc2093392788@nixpkgs.nixlore.dev>
In-Reply-To: <402267.patch.512ecb0658c5@nixpkgs.nixlore.dev>
References: <402267@nixpkgs.nixlore.dev> <402267.patch.512ecb0658c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402267#discussion_r2093392788
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
> @@ -0,0 +1,194 @@
> [...]
> +                "galene-file-transfer "
> +                + "-to '${galeneTestGroupAdminName}' "
> +                + "-insecure 'http://localhost:${builtins.toString galenePort}/group/test/' "
> +                + "${galeneTestGroupsDir}/test.json " # just try sending the groups file
> +                + " >&2 &"
> +            )
> +            machine.sleep(5) # Give pop-up some time to appear
> +            machine.wait_for_text(r"(offered to send us a file|Accept|Reject|disclose your IP)")

We could also accept the transfer and verify that it's been received, but just having the offer might be enough.
