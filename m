From: "chrichrichri" <chrichrichri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgmatic service cannot import apprise
Date: Tue, 20 Jan 2026 16:25:33 +0000
Message-ID: <345476.c3773804610@nixpkgs.nixlore.dev>
In-Reply-To: <345476@nixpkgs.nixlore.dev>
References: <345476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345476#issuecomment-3773804610
X-GitHub-Login: chrichrichri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime I got it working, by adding an overlay manually. This works fine for me. 

```
nixpkgs.overlays =
    [
      # Add apprise to borgmatic to allow easy email messaging
      (self: super: {
        borgmatic = super.borgmatic.overridePythonAttrs (old: {
          propagatedBuildInputs = old.propagatedBuildInputs ++ [
            super.python3Packages.apprise
          ];
        });
      })
    ];
```
