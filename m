From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: listenOptions doesn't take effec
Date: Thu, 27 Feb 2025 19:24:15 +0000
Message-ID: <383904.c2688901038@nixpkgs.nixlore.dev>
In-Reply-To: <383904@nixpkgs.nixlore.dev>
References: <383904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383904#issuecomment-2688901038
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Samples of other people's config in the internet seem to indicate that the syntax is supposed to look like this: https://github.com/ciderale/qemu-nixos/blob/b17f1029bde4e508ef52376f25253a1fb4982261/docker-duck.nix#L57-L60
> 
>         listenOptions = [
>           "/run/docker.sock"
>           "0.0.0.0:2375"
>         ];
> Can you please report wether any of this information allows you to reach docker via something like netcat? Ideally with `nc -v` or something like that

As I [described here](https://discourse.nixos.org/t/why-might-virtualisation-docker-listenoptions-have-no-effect/60567), I tried different syntax variants, with no difference in outcome. "0.0.0.0:port" is just an abbreviated version of "tcp://0.0.0.0:port". The omitted protocol specifier is inferred by the underlying libraries. In any case, I would expect, `netstat -lpnt` to show a process listening on the specified port, but that's not the case. Is my assumption wrong? Should I try using `netcat` anyway?
