From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `extraPolicies` doesn't work on firefox-devedition-bin
Date: Sun, 13 Apr 2025 15:09:14 +0000
Message-ID: <265779.c2799990122@nixpkgs.nixlore.dev>
In-Reply-To: <265779@nixpkgs.nixlore.dev>
References: <265779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265779#issuecomment-2799990122
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the wrong information I found it really odd that the path for the dev-edition is different from the normal Firefox so I immediately jumped to conclusions.

I ran a `strace` and apperently firefox tries searching for the `policies.json` file in the unwrapped directory instead of the wrapped one. 

```
openat(AT_FDCWD, "/nix/store/3flprhc4gv9w692dsg9i87g5203r2kg9-firefox-developer-edition-bin-unwrapped-133.0b1/lib/firefox-bin-133.0b1/distribution/policies.json", O_RDONLY) = 39
```

Do you have any idea why that could be the case?
