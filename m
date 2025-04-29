From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: 0.9.36 -> 0.9.38
Date: Tue, 29 Apr 2025 15:10:17 +0000
Message-ID: <401550.c2839286431@nixpkgs.nixlore.dev>
In-Reply-To: <401550@nixpkgs.nixlore.dev>
References: <401550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401550#issuecomment-2839286431
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting. Guess we can [wrap the executable](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper) with the env var, or maybe set this:
> 
> ```nix
>   preBuild = ''
>     ...
>     pnpm exec next telemetry disable
>     pnpm exec next telemetry status
>   '';
> ```

If I'm not mistaken the telemetry is collected when building something with next, so I tried to prepend `pnpm exec next telemetry disable` to the `preBuild` phase.

While building, the following message is returned:
```
Attention: Next.js now collects completely anonymous telemetry regarding usage.
This information is used to shape Next.js' roadmap and prioritize features.
You can learn more, including how to opt-out if you'd not like to participate in this anonymous program, by visiting the following URL:
https://nextjs.org/telemetry

Your preference has been saved to /build/tmp.cnYoXGfbhx/.config/nextjs-nodejs/config.json.

Status: Disabled

You have opted-out of Next.js' anonymous telemetry program.
No data will be collected from your machine.
```

So it seems, it's storing the chosen preference in a file. Is that a problem as another file is created during build of the nixpkg or is that fine?
