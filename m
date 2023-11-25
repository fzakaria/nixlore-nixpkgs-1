From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.3.43 -> 6.3.44
Date: Sat, 25 Nov 2023 21:58:00 +0000
Message-ID: <269842.rc1405242471@nixpkgs.nixlore.dev>
In-Reply-To: <269842.rc1405199701@nixpkgs.nixlore.dev>
References: <269842@nixpkgs.nixlore.dev> <269842.rc1405199701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269842#discussion_r1405242471
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
> @@ -15,17 +15,22 @@ let
> [...]
> -  buildInputs = [ (python3.withPackages (ps: [ ps.requests ])) ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    (python3.withPackages (ps: [ ps.requests ]))
> +  ];

When I read a commit that bumps a version, I expect it to only do that. My mind is focused on "what's the required changes needed to do the update?". If there's unrelated changes, that's distracting. Also, version bumps pull in new code from the internet, which I think requires more careful review than reformatting changes.

Reformatting in a version bump PR is fine of course, but I think they should be a separate commit, where one can say what is done and why. (In this case, I don't even know why those 9 lines are changed. Is it an automated tool that did it? Or did the author do it manually because they think it improves readability?)

Does it make sense? Thoughts?

> I often get encouraged to do this kind of refactoring as part of a package update ( e.g. https://github.com/NixOS/nixpkgs/pull/266533#discussion_r1398411940 ).

Isn't that just about "sha256" -> "hash"? The line gets changed anyway in a version bump, so I think that's OK.
