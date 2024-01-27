From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.b2sdk: 1.24.1 -> 1.29.0
Date: Sat, 27 Jan 2024 03:48:06 +0000
Message-ID: <274186.c1912953000@nixpkgs.nixlore.dev>
In-Reply-To: <274186@nixpkgs.nixlore.dev>
References: <274186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274186#issuecomment-1912953000
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

23879b924170fd80e3fbc5da1e365617574c4d6c seems to have broken `duplicity`:

```
$ $(nix-build -A duplicity)/bin/duplicity /var/empty b2://foo 
BackendException: Could not initialize backend: No module named 'b2sdk.download_dest'
```

I'm guessing this is due to duplicity being out of date, but I wanted to mention it here anyway.
