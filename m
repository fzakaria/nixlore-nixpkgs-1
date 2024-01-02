From: "jschx" <jschx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufetch: init at 0.3
Date: Tue, 02 Jan 2024 02:24:55 +0000
Message-ID: <266274.c1873573237@nixpkgs.nixlore.dev>
In-Reply-To: <266274@nixpkgs.nixlore.dev>
References: <266274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266274#issuecomment-1873573237
X-GitHub-Login: jschx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm the author of ufetch. Here's my attempt at a fix:

```
#!/bin/sh

for profile in $NIX_PROFILES; do
  if [ -d "$profile" ]; then
    packages="$((packages + $(nix-store -q --requisites "$profile" | wc -l)))"
  fi
done

echo "$packages"
```

Try it out and see if it matches your expectations. If it looks good, I can make the change and tag a new release.
