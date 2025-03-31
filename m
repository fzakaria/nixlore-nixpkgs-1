From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] restate: 1.1.6 -> 1.2.1
Date: Mon, 31 Mar 2025 19:46:23 +0000
Message-ID: <382395.c2767235965@nixpkgs.nixlore.dev>
In-Reply-To: <382395@nixpkgs.nixlore.dev>
References: <382395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382395#issuecomment-2767235965
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@musjj Please, use this - the cargo's skip flag simply does not seem to support paths

```nix
  checkFlags = [
    "--skip replicated_loglet"
    "--skip fast_forward_over_trim_gap"
  ];
```

And add a mention of this new issue: https://github.com/restatedev/restate/issues/3052 regarding the `replicated_loglet` test and then this PR should be good to go.

It would have been better to use the nextest's [fitlersets](https://nexte.st/docs/filtersets/), but Nix seems to escape parentheses preventing the bash from parsing the flag. I am out of ideas on how to stop it from happening.

 ```nix
   cargoTestFlags = [
    "--filterset"
    "not (package(=restate-server) and (test(=replicated_loglet) or test(=fast_forward_over_trim_gap)))"
  ];
 ```
