From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gowall: 0.2.0 > 0.2.1
Date: Wed, 23 Apr 2025 20:53:49 +0000
Message-ID: <400919.c2825480606@nixpkgs.nixlore.dev>
In-Reply-To: <400919@nixpkgs.nixlore.dev>
References: <400919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400919#issuecomment-2825480606
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aspauldingcode 

> What is export $HOME= variable for

The original PR has more info on it. There was an error like this:

```
2025/04/15 04:48:10 Error: Could not create config directory: mkdir /homeless-shelter: permission denied
2025/04/15 04:48:10 Error: Could not create config directory: mkdir /homeless-shelter: permission denied
2025/04/15 04:48:10 Error: Could not create config directory: mkdir /homeless-shelter: permission denied
```

`/homeless-shelter` is the `$HOME` directory, but it doesn't exist and can't be created. That's why for this tool, we set HOME to a temporary directory, which is writable.
