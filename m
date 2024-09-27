From: "tschan" <tschan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd service fails to start on unstable
Date: Fri, 27 Sep 2024 17:45:13 +0000
Message-ID: <344901.c2379773072@nixpkgs.nixlore.dev>
In-Reply-To: <344901@nixpkgs.nixlore.dev>
References: <344901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344901#issuecomment-2379773072
X-GitHub-Login: tschan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the cause is nothing in nixpkgs but a change in Impermanence. Reverting the following update makes the system bootable again:

```
• Updated input 'impermanence':
    'github:nix-community/impermanence/63f4d0443e32b0dd7189001ee1894066765d18a5' (2024-09-07)
  → 'github:nix-community/impermanence/8514fff0f048557723021ffeb31ca55f69b67de3' (2024-09-24)
```

I guess I'll check the Impermanence repo and raise an issue there.
