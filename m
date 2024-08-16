From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Fri, 16 Aug 2024 16:22:49 +0000
Message-ID: <334903.rc1720056827@nixpkgs.nixlore.dev>
In-Reply-To: <334903.rc1718724877@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev> <334903.rc1718724877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#discussion_r1720056827
X-GitHub-Login: abysssol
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

> one Systemd service per download

I don't think either option is strictly better or worse; there are multiple tradeoffs to switching to multiple units or template units.

Pros:
- individual model downloads can fail and restart individually, potentially for separate reasons (eg network failure and invalid model name)
- logs would be isolated between a particular model and the unit that downloaded it
- no bash script that could be hiding obscure bugs (though bash isn't technically the only option)

Cons:
- it's difficult to restart all model downloads at once, since they are split among multiple different units
  - may not be a problem if support is added for timers to automatically update models periodically
- what happens if the user passes a string containing characters that are illegal in filenames?
  - should a check be added to verify that only legal characters are used?
  - should any characters be substituted in the unit name (eg replace `:` with `-`)?
  - is there some practical way to check the requested model against all possible models?

Overall, I think multiple units is slightly better, but has relatively minor additional benefits for a disproportionate amount of time and effort. It seems to me that it may be better to merge it as is, immediately improving user experience, and leave this change for another pull request.
