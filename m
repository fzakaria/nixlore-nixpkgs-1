From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] src.meta.changelog
Date: Mon, 09 Sep 2024 14:40:28 +0000
Message-ID: <338366.c2338313981@nixpkgs.nixlore.dev>
In-Reply-To: <338366@nixpkgs.nixlore.dev>
References: <338366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338366#issuecomment-2338313981
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After mulling on this more, even `inherit (src.meta) changelog` seems too implicit. How would the user know it points to the release unless they read the code?

Maybe a better direction would be a lib that builds common URLs, and maybe used like this:
```
meta = {
  changelog = lib.urls.github.repo_release src;
};
```

Not a priority so I'm closing this for now
