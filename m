From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-legend-of-edgar: 1.36-unstable-2023-07-11 -> 1.37
Date: Mon, 13 Jan 2025 22:52:33 +0000
Message-ID: <373578.c2588395333@nixpkgs.nixlore.dev>
In-Reply-To: <373578@nixpkgs.nixlore.dev>
References: <373578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373578#issuecomment-2588395333
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> game starts but crashes when I press space
> 
> ```
> *** buffer overflow detected ***: terminated
> Aborted (core dumped)
> ```

That sounds like the side-effect of 

```nix
  hardeningDisable = [
    "fortify"
  ];
```

Oh, I was able to reproduce it after dropping local state as `rm -rfv ~/.parallelrealities/edgar/`. Converting to draft to investigate. Thank you for the report!
