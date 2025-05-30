From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] galene-*: init
Date: Fri, 30 May 2025 18:52:22 +0000
Message-ID: <402267.rc2116464192@nixpkgs.nixlore.dev>
In-Reply-To: <402267.rc2093392788@nixpkgs.nixlore.dev>
References: <402267@nixpkgs.nixlore.dev> <402267.rc2093392788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402267#discussion_r2116464192
X-GitHub-Login: OPNA2608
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

Accepting transfer and waiting for result to match original file now.
