From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Thu, 15 Aug 2024 17:19:43 +0000
Message-ID: <334903.rc1718743493@nixpkgs.nixlore.dev>
In-Reply-To: <334903.rc1718724877@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev> <334903.rc1718724877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#discussion_r1718743493
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -255,14 +260,44 @@ in
> [...]
> +          for job in $(jobs -p); do
> +            wait $job
> +            exit_code="$?"
> +
> +            if [ "$exit_code" != 0 ]; then
> +              exit "$exit_code"
> +            fi
> +          done

> I don't really understand this part. First time I see the jobs command.

A bash-ism for when you spawn subprocesses using `cmd &`.
This is nice compared to the previous state, and I wouldn't mind merging this, but if we're discussing this bit, I'd say:

- This could get the user rate-limited by upstream, since all of these `pull`s start simultaneously without any batching
- If the first job fails, all the others are cancelled immediately? Or are they? Depends on how systemd does the clean-up, since there's no `trap`


If we're looking for alternatives, one would be to make this a template job, and make ollama depend (`wants`) on a list of these template services. If we had to escape the names, we could e.g. generate a json mapping the escaped names into full URIs (or whatever ollama uses) and have the template unit convert the escaped name using json and pull that single model. This way they're cancelled independently, the progress is preserved, and we're also avoiding the bash magic in favour of systemd magic.

Personally, I'd be much more interested in using static models as FODs, but I'm not currently using ollama
